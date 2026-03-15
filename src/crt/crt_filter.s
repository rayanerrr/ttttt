/*
Signature : void crtFilter(Image& img, int scanlineSpacing)

Paramètres :
img : la référence vers l’image à modifier (sur place)
scanlineSpacing : espacement entre les lignes que l’on va dessiner sur l’image pour l’effet CRT


Description : Cette fonction applique un filtre global à une image afin de reproduire l’apparence d’un ancien écran CRT. Elle combine les deux fonctions précédentes.
Il faut parcourir TOUS les pixels et appliquer les traitements suivants:
1.	Appeler applyScanline() 
    	Si la ligne y est un multiple de scanlineSpacing on applique un assombrissement de 60 %.

2.	Appler applyPhosphor()
        Le paramètre subpixel est déterminé par la position horizontale du pixel : x % 3

*/
.data   

full_color:
    .int 100

less_color:
    .int 60

max_index:
    .int 3

.text 
.globl crtFilter                      

crtFilter:
    # prologue
    pushl   %ebp                      
    movl    %esp, %ebp                  

    # TODO
    pushl %ebx  #x
    pushl %esi  #adresse
    pushl %edi  #y

    movl 8(%ebp), %esi  #esi = &img
    xorl %edi, %edi     #y = 0

crt_debut_boucle_y:
    movl 4(%esi), %eax      #%eax = img.hauteur
    cmpl %eax, %edi         # y >= hauteur ?
    jae crt_fin_boucle_y

    xorl %ebx, %ebx

crt_debut_boucle_x:
    movl (%esi), %eax   #%eax = img.largeur
    cmpl %eax, %ebx     # x >= largeur ?
    jae crt_fin_boucle_x


    movl %edi, %eax
    cdq
    idivl 12(%ebp)  #%edx = y % scanlinescaping

    movl full_color, %ecx
    cmpl $0, %edx
    jne crt_pas_scanline
    movl $60, %ecx

crt_pas_scanline:
    movl 8(%esi), %eax #%eax = pixels**
    movl (%eax, %edi, 4), %eax
    leal (%eax, %ebx, 4), %eax


    pushl %ecx  #percent
    pushl %eax  #&pixel
    call applyScanline
    addl $8, %esp

    movl %ebx, %eax
    cdq
    idivl max_index
    movl %edx, %ecx



    movl 8(%esi), %eax
    movl (%eax, %edi, 4), %eax
    leal (%eax, %ebx, 4), %eax



    pushl %ecx
    pushl %eax
    call applyPhosphor
    addl $8, %esp

    incl %ebx
    jmp crt_debut_boucle_x

crt_fin_boucle_x:
    incl %edi
    jmp crt_debut_boucle_y

crt_fin_boucle_y:
    popl %edi
    popl %esi 
    popl %ebx

    # epilogue
    leave 
    ret 

