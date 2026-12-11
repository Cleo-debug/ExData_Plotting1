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

#畫用電功率變化
png("plot2.png", width = 480, height = 480)

plot(data$datetime,
     data$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power (kilowatts)")

dev.off()