#cargar datos
datos <- read.table("data/household_power_consumption.txt", 
                    header = TRUE, sep = ";", na.strings = "?", 
                    stringsAsFactors = FALSE)

#filtro de fechas con hora
datos$Date <- as.Date(datos$Date, format = "%d/%m/%Y")
subset_datos <- subset(datos, Date >= as.Date("2007-02-01") & Date <= as.Date("2007-02-02"))

#Grafica 3

#Uno fecha y hora
subset_datos$DateTime <- as.POSIXct(
  paste(subset_datos$Date, subset_datos$Time),
  format = "%Y-%m-%d %H:%M:%S"
)

png("plot3.png", width = 480, height = 480)
plot(subset_datos$DateTime, subset_datos$Sub_metering_1,
     type = "l",
     xlab = "",
     ylab = "Energy sub metering")
lines(subset_datos$DateTime, subset_datos$Sub_metering_2, col = "red")
lines(subset_datos$DateTime, subset_datos$Sub_metering_3, col = "blue")
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col    = c("black", "red", "blue"),
       lty    = 1,
       bty    = "n")
dev.off()

