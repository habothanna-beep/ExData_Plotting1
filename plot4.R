Sys.setlocale("LC_TIME", "C")

data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";",
                   na.strings = "?", stringsAsFactors = FALSE)
subData <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))
datetime <- strptime(paste(subData$Date, subData$Time, sep = " "), "%d/%m/%Y %H:%M:%S")

png("plot4.png", width = 480, height = 480)

# Nastavitev mreže 2 vrstici x 2 stolpca
par(mfrow = c(2, 2))

# 1. Zgoraj levo
plot(datetime, subData$Global_active_power,
     type = "l", xlab = "", ylab = "Global Active Power")

# 2. Zgoraj desno
plot(datetime, subData$Voltage,
     type = "l", xlab = "datetime", ylab = "Voltage")

# 3. Spodaj levo (legenda brez obrobe: bty = "n")
plot(datetime, subData$Sub_metering_1,
     type = "l", col = "black", xlab = "", ylab = "Energy sub metering")
lines(datetime, subData$Sub_metering_2, col = "red")
lines(datetime, subData$Sub_metering_3, col = "blue")
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1, bty = "n")

# 4. Spodaj desno
plot(datetime, subData$Global_reactive_power,
     type = "l", xlab = "datetime", ylab = "Global_reactive_power")

dev.off()