@echo off
setlocal EnableDelayedExpansion

:: Configura cores para exibição
color 0a
cls

:: Exibe informações da empresa
echo.
echo [1;36m==================================================[0m
echo [1;36m         AGUIAR INFORMATICA - IT Solutions         [0m
echo [1;36m==================================================[0m
echo.
echo [1;33mTelefone: (48) 9 9189-0567[0m
echo [1;33mSite: https://www.aguiarinformatica.com.br/[0m
echo [1;33mE-mail: suporte@aguiarinformatica.com.br[0m
echo.
echo [1;36m--------------------------------------------------[0m
echo.

:: Define o caminho para o arquivo na área de trabalho
set "outputfile=%USERPROFILE%\Desktop\MemoryInfo.txt"

:: Executa o comando WMIC e salva a saída em um arquivo temporário
echo [1;32mCOLETANDO INFORMACOES DA MEMORIA...[0m
wmic memorychip get Capacity, Manufacturer, PartNumber, Speed > "%temp%\memory_info.txt" || (
    echo [1;31mERRO: FALHA AO COLETAR INFORMACOES DA MEMORIA![0m
    pause
    exit /b 1
)

:: Adiciona cabeçalho da empresa ao arquivo final
echo AGUIAR INFORMATICA - IT Solutions > "!outputfile!"
echo ================================================== >> "!outputfile!"
echo Telefone: (48) 9 9189-0567 >> "!outputfile!"
echo Site: https://www.aguiarinformatica.com.br/ >> "!outputfile!"
echo E-mail: suporte@aguiarinformatica.com.br >> "!outputfile!"
echo. >> "!outputfile!"
echo INFORMACOES DA MEMORIA: >> "!outputfile!"
echo. >> "!outputfile!"

:: Copia o conteúdo do arquivo temporário para o arquivo final
type "%temp%\memory_info.txt" >> "!outputfile!"

:: Exibe o conteúdo do arquivo temporário na tela
echo.
echo [1;33mINFORMACOES DA MEMORIA:[0m
echo.
type "%temp%\memory_info.txt"
echo.

:: Pergunta ao usuário se deseja copiar o resultado para a área de transferência
:prompt
set /p copy_choice=[1;32mDESEJA COPIAR AS INFORMACOES PARA A AREA DE TRANSFERENCIA? (S/N): [0m
if /i "!copy_choice!"=="S" (
    clip < "%temp%\memory_info.txt" && (
        echo [1;32mINFORMACOES COPIADAS PARA A AREA DE TRANSFERENCIA![0m
    ) || (
        echo [1;31mERRO AO COPIAR PARA A AREA DE TRANSFERENCIA![0m
    )
) else if /i "!copy_choice!"=="N" (
    echo.
) else (
    echo [1;31mENTRADA INVALIDA! POR FAVOR, DIGITE S OU N.[0m
    goto prompt
)

:: Remove o arquivo temporário
del "%temp%\memory_info.txt"

:: Abre o arquivo no Bloco de Notas
echo.
echo [1;32mABRINDO INFORMACOES NO BLOCO DE NOTAS...[0m
start notepad "!outputfile!"

echo.
echo [1;36m--------------------------------------------------[0m
echo [1;36mOBRIGADO POR UTILIZAR SERVICOS DA AGUIAR INFORMATICA![0m
echo.

pause
endlocal