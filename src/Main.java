import javax.swing.JOptionPane;

public class Main {
    public static void main(String[] args) {

        //PARTE 1:
        //Registro de datos

        int cantidad = 0;

        do {
            String entrada = JOptionPane.showInputDialog("Ingrese la cantidad de puntajes (entre 5 y 15):");

            // VALIDACIÓN DE NULL (BOTÓN CANCELAR)
            if (entrada == null) {
                System.exit(0); // Se cierra el programa si cancelan
            }

            cantidad = Integer.parseInt(entrada);

            if (cantidad < 5 || cantidad > 15) {
                JOptionPane.showMessageDialog(null, "Error: La cantidad debe estar entre 5 y 15.");
            }
        } while (cantidad < 5 || cantidad > 15);


        int[] puntajes = new int[cantidad];

        // Llenar el arreglo
        for (int i = 0; i < cantidad; i++) {
            int p = -1;

            do {
                String entrada = JOptionPane.showInputDialog("Ingrese el puntaje " + (i + 1) + " (0 a 100):");

                // VALIDACIÓN DE NULL
                if (entrada == null) {
                    System.exit(0);
                }

                p = Integer.parseInt(entrada);

                if (p < 0 || p > 100) {
                    JOptionPane.showMessageDialog(null, "Error: El puntaje debe ser entre 0 y 100.");
                }
            } while (p < 0 || p > 100);

            puntajes[i] = p;
        }


        // PARTE 2:
        // Procesamiento


        int mayor = puntajes[0];
        int menor = puntajes[0];
        int suma = 0;
        int conteo90 = 0;

        for (int i = 0; i < cantidad; i++) {
            int p = puntajes[i];

            if (p > mayor) mayor = p;
            if (p < menor) menor = p;

            suma += p;

            if (p >= 90) conteo90++;
        }

        double promedio = (double) suma / cantidad;

        JOptionPane.showMessageDialog(null,
                "RESULTADOS\n" +
                        "Mayor: " + mayor + "\n" +
                        "Menor: " + menor + "\n" +
                        "Promedio: " + promedio + "\n" +
                        "Excelentes (>=90): " + conteo90
        );


        //PARTE 3:
        // Menú

        int opcion = 0;

        while (opcion != 4) {
            String menu = "MENÚ\n" +
                    "1. Ver todos\n" +
                    "2. Aprobados (>= 60)\n" +
                    "3. Reprobados (< 60)\n" +
                    "4. Salir";

            String entradaMenu = JOptionPane.showInputDialog(menu);

            // VALIDACIÓN DE NULL EN EL MENÚ
            if (entradaMenu == null) {
                opcion = 4; // Si cancelan, hacemos como que eligieron salir
            } else {
                opcion = Integer.parseInt(entradaMenu);
            }

            String msg = "";

            if (opcion == 1) {
                msg = "Todos los puntajes:\n";
                for (int i = 0; i < cantidad; i++) {
                    msg += puntajes[i] + " | ";
                }
                JOptionPane.showMessageDialog(null, msg);
            }
            else if (opcion == 2) {
                msg = "Aprobados:\n";
                for (int i = 0; i < cantidad; i++) {
                    if (puntajes[i] >= 60) {
                        msg += puntajes[i] + " | ";
                    }
                }
                JOptionPane.showMessageDialog(null, msg);
            }
            else if (opcion == 3) {
                msg = "Reprobados:\n";
                for (int i = 0; i < cantidad; i++) {
                    if (puntajes[i] < 60) {
                        msg += puntajes[i] + " | ";
                    }
                }
                JOptionPane.showMessageDialog(null, msg);
            }
            else if (opcion == 4) {
                JOptionPane.showMessageDialog(null, "Programa finalizado.");
            }
            else {
                JOptionPane.showMessageDialog(null, "Opción no válida");
            }
        }
    }
}