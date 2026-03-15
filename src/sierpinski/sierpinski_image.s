/*
Implementation en C:
void sierpinskiImage(uint32_t x, uint32_t y, uint32_t size, Image& img, Pixel color) {
    // vérifier les bornes
    if (x >= img.largeur || y >= img.hauteur) return;
    // Cas de base: dessiner un seul pixel
    if (size == 1) {
        img.pixels[y][x] = color;
        return;
    }
    uint32_t half = size / 2;
    // Triangle en bas à gauche
    sierpinskiImage(x, y + half, half, img, color);
    // Triangle en bas à droite
    sierpinskiImage(x + half, y + half, half, img, color);
    // Triangle du haut
    sierpinskiImage(x + half / 2, y, half, img, color);
}
L'algorithme fonctionne mieux avec des tailles puissances de 2.
L'appel de la fonction dans le main sera ainsi : sierpinskiImage(0, 0, 1024, img, color);
*/

.data
.text
.globl sierpinskiImage

sierpinskiImage:
    # prologue
    pushl   %ebp
    movl    %esp, %ebp
    pushl   %ebx                        # x
    pushl   %esi                        # y
    pushl   %edi                        # size / half

    movl    8(%ebp),  %ebx             # %ebx = x
    movl    12(%ebp), %esi             # %esi = y
    movl    16(%ebp), %edi             # %edi = size
    movl    20(%ebp), %eax             # %eax = &img

    # Vérification des bornes
    cmpl    (%eax),   %ebx             # x >= img.largeur ?
    jae     sierpinski_end
    cmpl    4(%eax),  %esi             # y >= img.hauteur ?
    jae     sierpinski_end

    # Cas de base : size == 1
    cmpl    $1, %edi
    jne     sierpinski_not_base

    movl    20(%ebp), %eax             # &img
    movl    8(%eax),  %eax             # pixels**
    movl    (%eax, %esi, 4), %eax      # pixels[y]
    movl    24(%ebp), %ecx             # color (4 octets)
    movl    %ecx, (%eax, %ebx, 4)      # pixels[y][x] = color
    jmp     sierpinski_end

sierpinski_not_base:
    # half = size / 2
    movl    %edi, %eax
    shrl    $1,   %eax                 # size >> 1
    movl    %eax, %edi                 # %edi = half

    # Appel 1 : sierpinskiImage(x, y + half, half, &img, color)
    pushl   24(%ebp)                   # color
    pushl   20(%ebp)                   # &img
    pushl   %edi                       # half
    movl    %esi, %eax
    addl    %edi,  %eax                # y + half
    pushl   %eax
    pushl   %ebx                       # x
    call    sierpinskiImage
    addl    $20, %esp

    # Appel 2 : sierpinskiImage(x + half, y + half, half, &img, color)
    pushl   24(%ebp)                   # color
    pushl   20(%ebp)                   # &img
    pushl   %edi                       # half
    movl    %esi, %eax
    addl    %edi,  %eax                # y + half
    pushl   %eax
    movl    %ebx, %eax
    addl    %edi,  %eax                # x + half
    pushl   %eax
    call    sierpinskiImage
    addl    $20, %esp

    # Appel 3 : sierpinskiImage(x + half/2, y, half, &img, color)
    pushl   24(%ebp)                   # color
    pushl   20(%ebp)                   # &img
    pushl   %edi                       # half
    pushl   %esi                       # y
    movl    %edi, %eax
    shrl    $1,   %eax                 # half / 2
    addl    %ebx, %eax                 # x + half/2
    pushl   %eax
    call    sierpinskiImage
    addl    $20, %esp

sierpinski_end:
    popl    %edi
    popl    %esi
    popl    %ebx
    # epilogue
    leave
    ret