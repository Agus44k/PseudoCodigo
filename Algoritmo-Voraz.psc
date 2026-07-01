// PSEUDOCODIGO 1 - ALGORITMO VORAZ
// Reserva de Canchas Deportivas
// Mayor cantidad de reservas sin conflicto de horario

Algoritmo ReservaVoraz

   Definir n, i, j, ultimoFin, totalAceptadas, rechazadas Como Entero;
   Definir tempHoraInicio, tempHoraFin Como Entero;
   Definir tempNombre Como Cadena;

   Definir nombre Como Cadena;
   Definir horaInicio Como Entero;
   Definir horaFin Como Entero;
   Dimension nombre[50];
   Dimension horaInicio[50];
   Dimension horaFin[50];

   Escribir "Ingrese el numero de reservas:";
   Leer n;

   Para i <- 1 Hasta n Hacer
      Escribir "--- Reserva ", i, " ---";
      Escribir "Nombre del cliente:";
      Leer nombre[i];
      Escribir "Hora de inicio (ej: 8 para las 8:00):";
      Leer horaInicio[i];
      Escribir "Hora de fin    (ej: 10 para las 10:00):";
      Leer horaFin[i];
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
            tempNombre     <- nombre[i];
            nombre[i]      <- nombre[j];
            nombre[j]      <- tempNombre;
         FinSi
      FinPara
   FinPara

   // Seleccion voraz
   ultimoFin      <- 0;
   totalAceptadas <- 0;
   Escribir "--- RESULTADO DE RESERVAS ---";

   Para i <- 1 Hasta n Hacer
      Si horaInicio[i] >= ultimoFin Entonces
         Escribir "[ACEPTADA]  ", nombre[i], "  ", horaInicio[i], ":00 - ", horaFin[i], ":00";
         ultimoFin      <- horaFin[i];
         totalAceptadas <- totalAceptadas + 1;
      Sino
         Escribir "[RECHAZADA] ", nombre[i], "  -> conflicto de horario";
      FinSi
   FinPara

   rechazadas <- n - totalAceptadas;
   Escribir "Reservas aceptadas  : ", totalAceptadas;
   Escribir "Reservas rechazadas : ", rechazadas;

FinAlgoritmo

