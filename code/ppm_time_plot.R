library(tidyverse)
library(ggplot2)
#load ppm data
first_second_day <- read.csv("../LoRa_finalproject/code/Raw_data/06-09-2026_06-16-2026.csv")
third_day <- read.csv("../LoRa_finalproject/code/Raw_data/06-26-2026.csv")
fourth_day <- read.csv("../LoRa_finalproject/code/Raw_data/06-30-2026.csv")
fifth_day <- read.csv("../LoRa_finalproject/code/Raw_data/07-07-2026.csv")
plots_info <- read.csv("../LoRa_finalproject/code/Raw_data/plots_info.csv")
plots_info <- plots_info |> mutate(plot = as.character(plot))
sam_plot <- read.csv("../LoRa_finalproject/code/Raw_data/sam_plot.csv")

# PEER REVIEW: I was unable to load in the csv since the file path is difference until code/Raw_data/06-09-2026_06-16-2026.csv" or the code folder. 
first_second_day <- read.csv("code/Raw_data/06-09-2026_06-16-2026.csv")
third_day <- read.csv("code/Raw_data/06-26-2026.csv")
fourth_day <- read.csv("code/Raw_data/06-30-2026.csv")
fifth_day <- read.csv("code/Raw_data/07-07-2026.csv")
plots_info <- read.csv("code/Raw_data/plots_info.csv")
plots_info <- plots_info |> mutate(plot = as.character(plot))
sam_plot <- read.csv("code/Raw_data/sam_plot.csv")

all_bind <- bind_rows(first_second_day, third_day, fourth_day, fifth_day) |> 
  rename(plot = "ID",
         area = "Area") |> 
  mutate(plot = as.character(plot)) |> 
  separate(plot, into = c("plot", "sam", "date"), 
           sep = "_", convert = FALSE) |> 
  inner_join(sam_plot, join_by(sam)) |> 
  select(plot, date, area, time)|> 
  inner_join(plots_info, join_by(plot))
all_bind

# PEER REVIEW: this might be my lack of fully understanding the subject for for your object name all_bind you might want to add something about it being the days like bind_all_days so as it continues to get used further down in the code it is clear what it is.

#get ppm from area:
#Gas == "N2O" ~ area / 505.2
#FUTURE ME: add if_CO2 to support off-target effect
#Gas == "CO2" ~ (area - 166.58) / 505.2
#optional if need more number of topics: add calculaion of these eqations through standards (data available .xls)

all_bind <- all_bind |> 
  mutate(ppm =(area/505.2))
all_bind

#apply function to calculate: (log(ppm*min-1))

#add horizontal line trend?
N20_raw_emission <- all_bind |> 
  ggplot(aes(x = date, y = ppm,
             color = spray_treatment)) +
  geom_point() +
  facet_wrap(~ field_treatment) +
  labs(x = "Date",
    y = "N2O (raw ppm)",
    color = "Spray treatment") +
  theme_bw()
N20_raw_emission

#future:maybe make it less redundant?? i feel there is a lot of extra lines

# PEER REVIEW: I would recommend adding in somewhere, whether it be in your readme or above each specific line of code you run the content from each week that you are using. This also might help some people who are strong in coding, like me, to understand more what is being done.  
# this is a great start and I love how you set up your README. It is very organized and I will take inspiration for my own project! I also think your files are organized well and where everything is was explained well in your README as well. 
