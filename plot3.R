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

#畫分項用電量，用不同色區分
png("plot3.png", width = 480, height = 480)
#建立第一條折線
plot(data$datetime,
     data$Sub_metering_1,
     type = "l",
     col = "yellow",
     xlab = "",
     ylab = "Energy sub metering")
#既有圖表上新增折線
lines(data$datetime,
      data$Sub_metering_2,
      col = "red")

lines(data$datetime,
      data$Sub_metering_3,
      col = "blue")
#加入圖例
#topright圖例放右上角
#lty用實線
legend("topright",
       legend = c("Sub_metering_1",
                  "Sub_metering_2",
                  "Sub_metering_3"),
       col = c("yellow", "red", "blue"),
       lty = 1)

dev.off()