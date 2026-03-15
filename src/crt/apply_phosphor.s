/*
Signature: void applyPhosphor(Pixel& p, int subpixel);

Paramètres:
p : la référence vers le pixel à modifier (sur place)
subpixel : indice du pixel dominant

Description : Le paramètre subpixel détermine quelle composante reste dominante :
	si subpixel == 0 → le rouge est conservé, le vert et le bleu sont réduits à 70 % de leur valeur initiale.
	si subpixel == 1→ le vert est conservé, le rouge et le bleu sont réduits à 70 % de leur valeur initiale.
	sinon → le bleu est conservé, le rouge et le vert sont réduits à 70 % de leur valeur initiale.

Encore une fois, puisqu’on travaille avec des divisions entières, la réduction se fait avec la formule suivante : nouvelle_valeur = valeur_originale × 70 / 100


*/
.data 

offset:
    .int 3

factor:
    .int 70

percent_conversion: 
    .int 100
        
.text 
.globl applyPhosphor                      

applyPhosphor:
    # prologue
    pushl   %ebp                      
    movl    %esp, %ebp                  

    # TODO
    #push mes callee saved
    pushl %ebx
    pushl %esi


    movl 8(%ebp), %esi
    movl 12(%ebp), %ebx


    cmpl $0, %ebx
    je cas0
    cmpl $1, %ebx
    je cas1
    jmp cas2

cas0:

    movb 1(%esi), %al
    movzx %al, %eax
    imull factor, %eax
    cdq
    idivl percent_conversion
    movb %al, 1(%esi)

    movb 2(%esi), %al
    movzx %al, %eax
    imull factor, %eax
    cdq
    idivl percent_conversion
    movb %al, 2(%esi)

    jmp fin



cas1:


    movb (%esi), %al
    movzx %al, %eax
    imull factor, %eax
    cdq
    idivl percent_conversion
    movb %al, (%esi)

    movb 2(%esi), %al
    movzx %al, %eax
    imull factor, %eax
    cdq
    idivl percent_conversion
    movb %al, 2(%esi)

    jmp fin



cas2:

    movb (%esi), %al
    movzx %al, %eax
    imull factor, %eax
    cdq
    idivl percent_conversion
    movb %al, (%esi)

    movb 1(%esi), %al
    movzx %al, %eax
    imull factor, %eax
    cdq
    idivl percent_conversion
    movb %al, 1(%esi)

    jmp fin


fin:
    popl %esi
    popl %ebx



    # epilogue
    leave 
    ret   

