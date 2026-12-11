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

#開480*480像素PNG檔
png("plot1.png", width = 480, height = 480)
#畫直方圖
hist(data$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
#關閉裝置並儲存檔案
dev.off()