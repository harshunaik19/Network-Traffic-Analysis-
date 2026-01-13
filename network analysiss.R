install.packages(c(
  "dplyr","ggplot2","lubridate","igraph","ggraph","tidyr","viridis"
))
install.packages("igraph")
install.packages("ggraph")
install.packages("viridis")
library(dplyr)
library(ggplot2)
library(lubridate)
library(igraph)
library(ggraph)
library(tidyr)
library(viridis)


set.seed(100)
n <- 500

data <- data.frame(
  Timestamp = seq(
    from = as.POSIXct("2025-01-01 00:00:00"),
    by = "min",
    length.out = n
  ),
  SourceIP = sample(c("192.168.1.2","192.168.1.3","192.168.1.10",
                      "10.0.0.5","10.0.0.9","172.16.0.3"), n, replace = TRUE),
  DestinationIP = sample(c("192.168.1.1","10.0.0.1","8.8.8.8",
                           "8.8.4.4","172.16.0.1"), n, replace = TRUE),
  Protocol = sample(c("TCP","UDP","ICMP"), n, replace = TRUE, prob = c(0.6, 0.3, 0.1)),
  PacketSize = sample(60:1500, n, replace = TRUE)
)



data$Timestamp <- ymd_hms(data$Timestamp)
data$Hour <- hour(data$Timestamp)
data$Minute <- minute(data$Timestamp)
data$Day <- day(data$Timestamp)

#ggplot section

#traffic volume by hour

hourly <- data %>% group_by(Hour) %>% summarise(Count = n())

ggplot(hourly, aes(Hour, Count)) +
  geom_line(size=1.2, color="blue") +
  geom_point(size=3) +
  labs(title="Traffic Volume by Hour", x="Hour", y="Packet Count") +
  theme_minimal()

#traffic volume by minute
minute_data <- data %>% group_by(Minute) %>% summarise(Count=n())

ggplot(minute_data, aes(Minute, Count)) +
  geom_area(fill="skyblue") +
  labs(title="Traffic Volume by Minute", x="Minute", y="Total Packets") +
  theme_minimal()

#protocol distribution
protocol_count <- data %>% group_by(Protocol) %>% summarise(Count=n())

ggplot(protocol_count, aes(Protocol, Count, fill=Protocol)) +
  geom_bar(stat="identity") +
  labs(title="Protocol Usage Distribution") +
  theme_minimal()


#packet size distribution
ggplot(data, aes(PacketSize)) +
  geom_histogram(bins=30, fill="darkgreen") +
  labs(title="Packet Size Distribution") +
  theme_minimal()

#boxplot packet size by protocol
ggplot(data, aes(Protocol, PacketSize, fill=Protocol)) +
  geom_boxplot() +
  labs(title="Packet Size by Protocol", x="Protocol", y="Packet Size") +
  theme_minimal()

#top source ip's
top_src <- data %>% group_by(SourceIP) %>% summarise(Count=n()) %>% arrange(desc(Count))

ggplot(top_src, aes(reorder(SourceIP, Count), Count)) +
  geom_bar(stat="identity", fill="steelblue") +
  coord_flip() +
  labs(title="Top Source IPs") +
  theme_minimal()


#top destination ip's
top_dst <- data %>% group_by(DestinationIP) %>% summarise(Count=n()) %>% arrange(desc(Count))

ggplot(top_dst, aes(reorder(DestinationIP, Count), Count)) +
  geom_bar(stat="identity", fill="purple") +
  coord_flip() +
  labs(title="Top Destination IPs") +
  theme_minimal()

#traffic heatmap
heatmap_data <- data %>% group_by(Hour, Protocol) %>% summarise(Count=n())

ggplot(heatmap_data, aes(Protocol, Hour, fill=Count)) +
  geom_tile() +
  scale_fill_viridis() +
  labs(title="Traffic Heatmap (Hour vs Protocol)") +
  theme_minimal()
#time series packet size trend
ggplot(data, aes(Timestamp, PacketSize)) +
  geom_line(color="red") +
  labs(title="Packet Size Trend Over Time") +
  theme_minimal()

#scatter plot
ggplot(data, aes(Hour, PacketSize, color=Protocol)) +
  geom_point(alpha=0.6) +
  labs(title="Packet Size vs Hour") +
  theme_minimal()


#network map
edges <- data %>% select(SourceIP, DestinationIP)

g <- graph_from_data_frame(edges, directed = TRUE)

#network map using ggraph
ggraph(g, layout = "fr") +
  geom_edge_link(alpha = .3) +
  geom_node_point(color="darkred", size=5) +
  geom_node_text(aes(label = name), repel = TRUE) +
  labs(title="Network Traffic Connection Map") +
  theme_void()
#anomaly detection

threshold <- quantile(data$PacketSize, 0.99)

anomalies <- data %>% filter(PacketSize > threshold)

head(anomalies)

#sumary
summary_report <- list(
  total_records = nrow(data),
  unique_source_ips = length(unique(data$SourceIP)),
  unique_destination_ips = length(unique(data$DestinationIP)),
  protocol_distribution = table(data$Protocol),
  anomaly_packets = nrow(anomalies)
)

summary_report
