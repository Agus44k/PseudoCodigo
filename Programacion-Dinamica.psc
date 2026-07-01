// PSEUDOCODIGO 2 - PROGRAMACION DINAMICA
// Reserva de Canchas Deportivas
// Maximizar ingresos totales sin conflicto de horario

Algoritmo ReservaDinamica

   Definir n, i, j, indComp Como Entero;
   Definir ingresoCon, ingresoSin, ingresoOptimo Como Real;
   Definir tempHoraInicio, tempHoraFin Como Entero;
   Definir tempIngreso Como Real;
   Definir tempNombre Como Cadena;
   Definir encontrado Como Logico;

   Definir nombre Como Cadena;
   Definir horaInicio Como Entero;
   Definir horaFin Como Entero;
   Definir monto Como Real;
   Definir dp Como Real;
   Dimension nombre[20];
   Dimension horaInicio[20];
   Dimension horaFin[20];
   Dimension monto[20];
   Dimension dp[20];

   Escribir "Ingrese el numero de reservas (max 20):";
   Leer n;

   Para i <- 1 Hasta n Hacer
      Escribir "--- Reserva ", i, " ---";
      Escribir "Nombre del cliente:";
      Leer nombre[i];
      Escribir "Hora de inicio (ej: 8 para las 8:00):";
      Leer horaInicio[i];
      Escribir "Hora de fin    (ej: 10 para las 10:00):";
      Leer horaFin[i];
      Escribir "Monto por esta reserva (S/.):";
      Leer monto[i];
   FinPara

   // Ordenar por hora de fin de menor a mayor
   Para i <- 1 Hasta n - 1 Hacer
      Para j <- i + 1 Hasta n Hacer
         Si horaFin[j] < horaFin[i] Entonces
            tempHoraFin    <- horaFin[i];
            horaFin[i]     <- horaFin[j];
            horaFin[j]     <- tempHoraFin;
            tempHoraInicio <- horaInicio[i];
            horaInicio[i]  <- horaInicio[j];
            horaInicio[j]  <- tempHoraInicio;
            tempIngreso    <- monto[i];
            monto[i]       <- monto[j];
            monto[j]       <- tempIngreso;
            tempNombre     <- nombre[i];
            nombre[i]      <- nombre[j];
            nombre[j]      <- tempNombre;
         FinSi
      FinPara
   FinPara

   // Caso base
   dp[1] <- monto[1];

   // Llenar tabla DP
   Para i <- 2 Hasta n Hacer
      indComp    <- 0;
      encontrado <- Falso;
      j          <- i - 1;

      Mientras j >= 1 Y encontrado = Falso Hacer
         Si horaFin[j] <= horaInicio[i] Entonces
            indComp    <- j;
            encontrado <- Verdadero;
         FinSi
         j <- j - 1;
      FinMientras

      // Opcion A: incluir reserva i
      Si indComp > 0 Entonces
         ingresoCon <- monto[i] + dp[indComp];
      Sino
         ingresoCon <- monto[i];
      FinSi

      // Opcion B: no incluir reserva i
      ingresoSin <- dp[i - 1];

      // Guardar la mejor opcion
      Si ingresoCon > ingresoSin Entonces
         dp[i] <- ingresoCon;
      Sino
         dp[i] <- ingresoSin;
      FinSi

   FinPara

   ingresoOptimo <- dp[n];

   // Mostrar tabla DP
   Escribir "--- TABLA DP ---";
   Para i <- 1 Hasta n Hacer
      Escribir "dp[", i, "] = S/.", dp[i], " (", nombre[i], " | ", horaInicio[i], ":00-", horaFin[i], ":00 | S/.", monto[i], ")";
   FinPara

   Escribir "Monto optimo total: S/.", ingresoOptimo;

FinAlgoritmo