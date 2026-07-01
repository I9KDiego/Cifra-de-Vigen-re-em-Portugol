programa
{
    inclua biblioteca Texto --> texto

    //=========================================================
    // Retorna a posição da letra no alfabeto:
    // A = 0, B = 1, ..., Z = 25
    // Se não for letra, retorna -1
    //=========================================================
    funcao inteiro posicao(caracter letra)
    {
        cadeia alfabeto = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
        inteiro i

        para(i = 0; i < texto.numero_caracteres(alfabeto); i++)
        {
            se(texto.obter_caracter(alfabeto, i) == letra)
            {
                retorne i
            }
        }

        retorne -1
    }

    //=========================================================
    // Converte número (0-25) em letra
    //=========================================================
    funcao caracter letra(inteiro pos)
    {
        cadeia alfabeto = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
        retorne texto.obter_caracter(alfabeto, pos)
    }

    //=========================================================
    // CIFRAR
    //=========================================================
    funcao cadeia cifrar(cadeia mensagem, cadeia chave)
    {
        cadeia resultado = ""

        inteiro i
        inteiro j = 0
        inteiro pTexto
        inteiro pChave
        inteiro soma

        para(i = 0; i < texto.numero_caracteres(mensagem); i++)
        {
            pTexto = posicao(texto.obter_caracter(mensagem, i))

            // Se não for letra (espaço, vírgula, etc.), copia direto
            se(pTexto == -1)
            {
                resultado = resultado + texto.obter_caracter(mensagem, i)
            }
            senao
            {
                pChave = posicao(texto.obter_caracter(chave, j))

                soma = pTexto + pChave

                se(soma > 25)
                {
                    soma = soma - 26
                }

                resultado = resultado + letra(soma)

                j++

                se(j == texto.numero_caracteres(chave))
                {
                    j = 0
                }
            }
        }

        retorne resultado
    }

    //=========================================================
    // DECIFRAR
    //=========================================================
    funcao cadeia decifrar(cadeia mensagem, cadeia chave)
    {
        cadeia resultado = ""

        inteiro i
        inteiro j = 0
        inteiro pTexto
        inteiro pChave
        inteiro diferenca

        para(i = 0; i < texto.numero_caracteres(mensagem); i++)
        {
            pTexto = posicao(texto.obter_caracter(mensagem, i))

            // Se não for letra, copia direto
            se(pTexto == -1)
            {
                resultado = resultado + texto.obter_caracter(mensagem, i)
            }
            senao
            {
                pChave = posicao(texto.obter_caracter(chave, j))

                diferenca = pTexto - pChave

                se(diferenca < 0)
                {
                    diferenca = diferenca + 26
                }

                resultado = resultado + letra(diferenca)

                j++

                se(j == texto.numero_caracteres(chave))
                {
                    j = 0
                }
            }
        }

        retorne resultado
    }

    //=========================================================
    // PROGRAMA PRINCIPAL
    //=========================================================
    funcao inicio()
    {
        cadeia textoOriginal
        cadeia chave
        cadeia cifrado
        cadeia decifrado

        escreva("Digite o texto: ")
        leia(textoOriginal)

        escreva("Digite a chave: ")
        leia(chave)

        // Converte para maiúsculas
        textoOriginal = texto.caixa_alta(textoOriginal)
        chave = texto.caixa_alta(chave)

        cifrado = cifrar(textoOriginal, chave)
        decifrado = decifrar(cifrado, chave)

        escreva("\nTexto original: ", textoOriginal)
        escreva("\nTexto cifrado : ", cifrado)
        escreva("\nDecifrado     : ", decifrado)
    }
}