# Branje podatkov
data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";",
                   na.strings = "?", stringsAsFactors = FALSE)

# Filtriranje na 1. in 2. februar 2007
subData <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))

# Odpiranje PNG naprave
png("plot1.png", width = 480, height = 480)

# Risanje histograma
hist(subData$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)",
     ylab = "Frequency")

# Zapiranje naprave (shrani sliko)
dev.off()

