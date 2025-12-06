import lexer.CMinusFlex;
import parser.CMinusParser;
import parser.sym;
import java_cup.runtime.Symbol;
import java.io.FileReader;
import java.io.BufferedReader;
import java.lang.reflect.Field;

public class Main {
    public static void main(String[] args) {
        try {
            if (args.length == 0) {
                System.out.println("Uso: java Main <arquivo.cm>");
                return;
            }
            
            System.out.println("=== Analisador C-Minus ===");
            System.out.println("Arquivo: " + args[0]);
            System.out.println();
            
            // Mostrar o conteudo do arquivo
            System.out.println("Conteudo do arquivo:");
            System.out.println("-------------------");
            BufferedReader br = new BufferedReader(new FileReader(args[0]));
            String line;
            int lineNum = 1;
            while ((line = br.readLine()) != null) {
                System.out.printf("%2d: %s\n", lineNum++, line);
            }
            br.close();
            System.out.println("-------------------");
            System.out.println();
            
            // Analise lexica (mostrar tokens)
            System.out.println("Tokens reconhecidos:");
            System.out.println("-------------------");
            FileReader fr1 = new FileReader(args[0]);
            CMinusFlex scanner1 = new CMinusFlex(fr1);
            Symbol token;
            int tokenCount = 0;
            while (true) {
                token = scanner1.next_token();
                if (token.sym == sym.EOF) break;
                tokenCount++;
                String tokenName = getTokenName(token.sym);
                String tokenValue = token.value != null ? " (" + token.value + ")" : "";
                System.out.printf("Token %3d: %-20s%s [linha: %d, coluna: %d]\n", 
                    tokenCount, tokenName, tokenValue, token.left + 1, token.right + 1);
            }
            fr1.close();
            System.out.println("-------------------");
            System.out.println("Total de tokens: " + tokenCount);
            System.out.println();
            
            // Analise sintatica
            System.out.println("Iniciando analise sintatica...");
            FileReader fr2 = new FileReader(args[0]);
            CMinusFlex scanner2 = new CMinusFlex(fr2);
            CMinusParser parser = new CMinusParser(scanner2);
            
            Symbol result = parser.parse();
            System.out.println();
            System.out.println("Analise sintatica concluida com sucesso!");
            
        } catch (Exception e) {
            System.err.println();
            System.err.println("Erro durante a analise:");
            e.printStackTrace();
        }
    }
    
    private static String getTokenName(int symValue) {
        try {
            Field[] fields = sym.class.getDeclaredFields();
            for (Field field : fields) {
                if (field.getType() == int.class) {
                    int value = field.getInt(null);
                    if (value == symValue) {
                        return field.getName();
                    }
                }
            }
        } catch (Exception e) {
            // Ignorar
        }
        return "UNKNOWN(" + symValue + ")";
    }
}