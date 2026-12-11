#下載資料集
#if判斷資料在不在

url <- "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip"

if (!file.exists("household_power_consumption.txt")) {
  download.file(url, destfile = "dataset.zip", mode = "wb")
  unzip("dataset.zip")
}

#讀取資料
data <- read.table(
  "household_power_consumption.txt",
  header = TRUE,
  sep = ";",
  na.strings = "?",
  stringsAsFactors = FALSE
)

#轉換日期格式
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

#篩選指定日期
data <- subset(data, Date >= "2007-02-01" &
                 Date <= "2007-02-02")

#合併日期和時間
data$datetime <- as.POSIXct(
  paste(data$Date, data$Time),
  format = "%Y-%m-%d %H:%M:%S",
  tz = "UTC"
)

#把四張折線圖排列進同一張
png("plot4.png", width = 480, height = 480)
#把繪圖區域分成兩行兩列
par(mfrow = c(2, 2))

# Top left
plot(data$datetime,
     data$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power")

# Top right
plot(data$datetime,
     data$Voltage,
     type = "l",
     xlab = "datetime",
     ylab = "Voltage")

# Bottom left
plot(data$datetime,
     data$Sub_metering_1,
     type = "l",
     col = "yellow",
     xlab = "",
     ylab = "Energy sub metering")

lines(data$datetime,
      data$Sub_metering_2,
      col = "red")

lines(data$datetime,
      data$Sub_metering_3,
      col = "blue")

#bty = "n" 代表移除圖例外框
legend("topright",
       legend = c("Sub_metering_1",
                  "Sub_metering_2",
                  "Sub_metering_3"),
       col = c("yellow", "red", "blue"),
       lty = 1,
       bty = "n")

# Bottom right
plot(data$datetime,
     data$Global_reactive_power,
     type = "l",
     xlab = "datetime",
     ylab = "Global_reactive_power")

dev.off()