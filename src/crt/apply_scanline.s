/*
Signature: void applyPhosphor(applyScanline& p, int percent);

Paramètres:
p : la référence vers le pixel à modifier (sur place)
percent : facteur d’assombrissement

Description : Cette fonction applique un facteur d’assombrissement à un pixel en multipliant chacune de ses composantes RGB par un pourcentage donné: nouvelle_valeur = valeur_orignale x percent / 100
*/    
.data
percent_conversion:
    .int 100

.text
.globl applyScanline

applyScanline:
    pushl   %ebp
    movl    %esp, %ebp
    pushl   %ebx
    pushl   %esi

    movl    8(%ebp),  %esi
    movl    12(%ebp), %ebx

    movb    (%esi),   %al
    movzbl  %al,      %eax
    imull   %ebx,     %eax
    cdq
    idivl   percent_conversion
    movb    %al,      (%esi)

    movb    1(%esi),  %al
    movzbl  %al,      %eax
    imull   %ebx,     %eax
    cdq
    idivl   percent_conversion
    movb    %al,      1(%esi)

    movb    2(%esi),  %al
    movzbl  %al,      %eax
    imull   %ebx,     %eax
    cdq
    idivl   percent_conversion
    movb    %al,      2(%esi)

    popl    %esi
    popl    %ebx
    leave
    ret