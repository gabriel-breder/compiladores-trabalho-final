echo "=== Compilação do C-Minus Compiler ==="
echo ""

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

check_error() {
    if [ $? -ne 0 ]; then
        echo -e "${RED}Erro na etapa: $1${NC}"
        exit 1
    fi
    echo -e "${GREEN}✓ $1 concluído${NC}"
}

echo -e "${YELLOW}1. Limpando arquivos antigos...${NC}"
rm -f lexer/*.class parser/*.class *.class
rm -f lexer/CMinusFlex.java
rm -f parser/CMinusParser.java parser/sym.java
rm -f lexer/sym.java
check_error "Limpeza"

echo -e "${YELLOW}2. Gerando parser com CUP...${NC}"
java -jar lib/java-cup-11b.jar -package parser -parser CMinusParser -symbols sym parser/cminus.cup
check_error "Geração do parser"

echo -e "${YELLOW}3. Organizando arquivos...${NC}"
mv sym.java parser/
mv CMinusParser.java parser/
check_error "Movendo arquivos"

echo -e "${YELLOW}4. Gerando scanner com JFlex...${NC}"
jflex -d lexer lexer/CMinusFlex.flex
check_error "Geração do scanner"

echo -e "${YELLOW}5. Compilando classes do parser...${NC}"
javac -cp .:lib/java-cup-11b-runtime.jar parser/*.java
check_error "Compilação do parser"

echo -e "${YELLOW}6. Compilando classes do lexer...${NC}"
javac -cp .:lib/java-cup-11b-runtime.jar lexer/*.java
check_error "Compilação do lexer"

echo -e "${YELLOW}7. Compilando Main...${NC}"
javac -cp .:lib/java-cup-11b-runtime.jar Main.java
check_error "Compilação do Main"

echo ""
echo -e "${GREEN}=== Compilação concluída com sucesso! ===${NC}"
echo ""
echo "Para executar, use:"
echo "  java -cp .:lib/java-cup-11b-runtime.jar Main teste.cm"