#cargar datos
datos <- read.table("data/household_power_consumption.txt", 
                    header = TRUE, sep = ";", na.strings = "?", 
                    stringsAsFactors = FALSE)

#filtro de fechas con hora
datos$Date <- as.Date(datos$Date, format = "%d/%m/%Y")
subset_datos <- subset(datos, Date >= as.Date("2007-02-01") & Date <= as.Date("2007-02-02"))

#Grafica 1
png("plot1.png", width = 480, height = 480)
hist(subset_datos$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
dev.off()

