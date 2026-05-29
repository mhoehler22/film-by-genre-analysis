#DSC520-T303
#Assignment 11.3
#Martin Hoehler
#3/2/24

library(data.table)
library(R.utils)
library(dplyr)
library(tidyr)
library(readxl)
library(ggplot2)

## Import Final .csv file from ex 10.3.  (Note, this is a continuation of the 
## code from ex 10.3.  For the full code, see the .rmd file.)

final_title <- read.csv("final_title_table.csv") %>% 
  filter(Release != 'NA') %>%
  filter(Budget != 'NA') %>%
  filter(genres != 'NA')

## Creating Summarized table by genre by year

total_by_year <- final_title %>%
  group_by(Year) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget), 
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide))

full_with_totals <- merge(x = final_title, y=total_by_year,
                          by.x = "Year",
                          by.y = "Year"
                          ) 

full_with_totals$Perc_total_counts = 1/full_with_totals$Total_Counts
full_with_totals$Worldwide_to_Budget_Ratio = full_with_totals$Worldwide/full_with_totals$Budget
full_with_totals$National_to_Budget_Ratio = full_with_totals$Gross/full_with_totals$Budget
full_with_totals$Perc_total_budget = full_with_totals$Budget/full_with_totals$Total_budget
full_with_totals$Perc_total_National = full_with_totals$Gross/full_with_totals$Total_National
full_with_totals$Perc_total_Worldwide = full_with_totals$Worldwide/full_with_totals$Total_Worldwide
full_with_totals$DistGroup = case_when(
  full_with_totals$Distributor == "-" ~ "NA",
  full_with_totals$Distributor %in% c("Warner Bros.", "Walt Disney Studios Motion Pictures",
                   "Universal Pictures", "Twentieth Century Fox", 
                   "Sony Pictures Releasing", "Paramount Pictures", 
                   "Lions Gate Films", "DreamWorks", "New Line Cinema", 
                   "DreamWorks Distribution", "Metro-Goldwyn-Mayer (MGM)", 
                   "Screen Gems", "Miramax", "Focus Features", 
                   "Revolution Studios", "The Weinstein Company", 
                   "20th Century Studios", "Summit Entertainment") ~ "Major Studio",
  full_with_totals$Distributor %in% c("Open Road Films (II)", "STX Entertainment",
                                      "Sony Pictures Classics", "Relativity Media", 
                                      "TriStar Pictures", "Dimension Films", 
                                      "Columbia Pictures", "United Artists Releasing",
                                      "Roadside Attractions", "A24", "FilmDistrict",
                                      "Overture Films", "Paramount Vantage", 
                                      "CBS Films", "Bleecker Street Media", 
                                      "United Artists", "Entertainment Studios Motion Pictures",
                                      "Freestyle Releasing", "Annapurna Pictures", "Neon", 
                                      "Rogue Pictures", "Searchlight Pictures", 
                                      "Clarius Entertainment", "Broad Green Pictures", 
                                      "Warner Independent Pictures (WIP)", "USA Films", 
                                      "Artisan Entertainment") ~ "Medium Studio",
  .default = "Small Studio"
)

Comedy_by_year <- full_with_totals %>% filter(Comedy == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
            )
  Comedy_by_year$Genre = 'Comedy'
  
Documentary_by_year <- full_with_totals %>% filter(Documentary == 1) %>%
    group_by(Year, DistGroup) %>%
    summarize(Total_Counts = n(), Total_budget = sum(Budget),
              Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
              Perc_total_counts = sum(Perc_total_counts),
              Perc_total_budget = sum(Perc_total_budget),
              Perc_total_National = sum(Perc_total_National),
              Perc_total_Worldwide = sum(Perc_total_Worldwide)
    )
Documentary_by_year$Genre = 'Documentary'

Drama_by_year <- full_with_totals %>% filter(Drama == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Drama_by_year$Genre = 'Drama'

Adventure_by_year <- full_with_totals %>% filter(Adventure == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Adventure_by_year$Genre = 'Adventure'

Action_by_year <- full_with_totals %>% filter(Action == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Action_by_year$Genre = 'Action'

Horror_by_year <- full_with_totals %>% filter(Horror == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Horror_by_year$Genre = 'Horror'

Crime_by_year <- full_with_totals %>% filter(Crime == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Crime_by_year$Genre = 'Crime'

Music_by_year <- full_with_totals %>% filter(Music == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Music_by_year$Genre = 'Music'

Fantasy_by_year <- full_with_totals %>% filter(Fantasy == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Fantasy_by_year$Genre = 'Fantasy'

Thriller_by_year <- full_with_totals %>% filter(Thriller == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Thriller_by_year$Genre = 'Thriller'

Biography_by_year <- full_with_totals %>% filter(Biography == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Biography_by_year$Genre = 'Biography'

Romance_by_year <- full_with_totals %>% filter(Romance == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Romance_by_year$Genre = 'Romance'

Animation_by_year <- full_with_totals %>% filter(Animation == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Animation_by_year$Genre = 'Animation'

Sci_Fi_by_year <- full_with_totals %>% filter(Sci_Fi == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Sci_Fi_by_year$Genre = 'Sci_Fi'

Musical_by_year <- full_with_totals %>% filter(Musical == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Musical_by_year$Genre = 'Musical'

War_by_year <- full_with_totals %>% filter(War == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
War_by_year$Genre = 'War'

Family_by_year <- full_with_totals %>% filter(Family == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Family_by_year$Genre = 'Family'

Western_by_year <- full_with_totals %>% filter(Western == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Western_by_year$Genre = 'Western'

History_by_year <- full_with_totals %>% filter(History == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
History_by_year$Genre = 'History'

Sport_by_year <- full_with_totals %>% filter(Sport == 1) %>%
  group_by(Year, DistGroup) %>%
  summarize(Total_Counts = n(), Total_budget = sum(Budget),
            Total_National = sum(Gross), Total_Worldwide = sum(Worldwide),
            Perc_total_counts = sum(Perc_total_counts),
            Perc_total_budget = sum(Perc_total_budget),
            Perc_total_National = sum(Perc_total_National),
            Perc_total_Worldwide = sum(Perc_total_Worldwide)
  )
Sport_by_year$Genre = 'Sport'

Genre_stack <- rbind(Action_by_year, Adventure_by_year, Animation_by_year, Biography_by_year,
      Comedy_by_year, Crime_by_year, Documentary_by_year, Drama_by_year,
      Family_by_year, Fantasy_by_year, History_by_year, Horror_by_year,
      Music_by_year, Musical_by_year, Romance_by_year, Sci_Fi_by_year, 
      Sport_by_year, Thriller_by_year, War_by_year, Western_by_year)
Genre_stack$Worldwide_to_Budget_Ratio = Genre_stack$Total_Worldwide/Genre_stack$Total_budget
Genre_stack$National_to_Budget_Ratio = Genre_stack$Total_National/Genre_stack$Total_budget


Major_Genre_stack <- Genre_stack %>% filter(DistGroup=="Major Studio")
Medium_Genre_stack <- Genre_stack %>% filter(DistGroup=="Medium Studio")
Small_Genre_stack <- Genre_stack %>% filter(DistGroup=="Small Studio")

ggplot(data=Major_Genre_stack, aes(x=Year, y=Perc_total_budget, group=Genre)) +
  geom_line() + 
  ggtitle("% of Total Budget spent each year, per Genre: Major Studios")+
  scale_x_continuous(breaks = c(2000, 2010, 2020))+
    facet_wrap(~Genre, scales = "free")

ggplot(data=Medium_Genre_stack, aes(x=Year, y=Perc_total_budget, group=Genre)) +
  geom_line() + 
  ggtitle("% of Total Budget spent each year, per Genre: Medium Studios")+
  scale_x_continuous(breaks = c(2000, 2010, 2020))+
  facet_wrap(~Genre, scales = "free")

ggplot(data=Small_Genre_stack, aes(x=Year, y=Perc_total_budget, group=Genre)) +
  geom_line() + 
  ggtitle("% of Total Budget spent each year, per Genre: Small Studios")+
  scale_x_continuous(breaks = c(2000, 2010, 2020))+
  facet_wrap(~Genre, scales = "free")

ggplot(data=Major_Genre_stack, aes(x=Year, y=Perc_total_counts, group=Genre)) +
  geom_line() + 
  ggtitle("% of Total Count of movies each year, per Genre: Major Studios")+
  scale_x_continuous(breaks = c(2000, 2010, 2020))+
  facet_wrap(~Genre, scales = "free")


## Resources used:
## Multiple joins: https://www.statology.org/join-multiple-data-frames-dplyr/

cor_test_major <- Major_Genre_stack %>%
  group_by(Genre) %>%
  summarize(Major = cor(Perc_total_counts, Year))

cor_test_medium <- Medium_Genre_stack %>%
  group_by(Genre) %>%
  summarize(Medium = cor(Perc_total_counts, Year))

cor_test_small <- Small_Genre_stack %>%
  group_by(Genre) %>%
  summarize(Small = cor(Perc_total_counts, Year))

cor_test <- cor_test_major %>% full_join(cor_test_medium, by = "Genre") %>%
  full_join(cor_test_small, by = "Genre")

cor_test
    
## Gross to Budget Ratio

ggplot(data=Major_Genre_stack, aes(x=Year, y=Worldwide_to_Budget_Ratio, group=Genre)) +
  geom_line() + 
  ggtitle("Worldwide Gross to Budget Ratio each year, per Genre: Major Studios")+
  scale_x_continuous(breaks = c(2000, 2010, 2020))+
  facet_wrap(~Genre, scales = "free")

ggplot(data=Medium_Genre_stack, aes(x=Year, y=Worldwide_to_Budget_Ratio, group=Genre)) +
  geom_line() + 
  ggtitle("Worldwide Gross to Budget Ratio each year, per Genre: Medium Studios")+
  scale_x_continuous(breaks = c(2000, 2010, 2020))+
  facet_wrap(~Genre, scales = "free")

ggplot(data=Major_Genre_stack, aes(x=Year, y=National_to_Budget_Ratio, group=Genre)) +
  geom_line() + 
  ggtitle("National Gross to Budget Ratio each year, per Genre: Major Studios")+
  scale_x_continuous(breaks = c(2000, 2010, 2020))+
  facet_wrap(~Genre, scales = "free")

ggplot(data=Medium_Genre_stack, aes(x=Year, y=National_to_Budget_Ratio, group=Genre)) +
  geom_line() + 
  ggtitle("National Gross to Budget Ratio each year, per Genre: Medium Studios")+
  scale_x_continuous(breaks = c(2000, 2010, 2020))+
  facet_wrap(~Genre, scales = "free")

## Profit Correlations

cor_Wprofit_major <- Major_Genre_stack %>% filter(Year < 2020) %>% 
  group_by(Genre) %>%
  summarize(Major_World = cor(Worldwide_to_Budget_Ratio, Year))

cor_Wprofit_medium <- Medium_Genre_stack %>% filter(Year < 2020) %>%
  group_by(Genre) %>%
  summarize(Medium_World = cor(Worldwide_to_Budget_Ratio, Year))

cor_Wprofit_small <- Small_Genre_stack %>% filter(Year < 2020) %>%
  group_by(Genre) %>%
  summarize(Small_World = cor(Worldwide_to_Budget_Ratio, Year))

cor_Nprofit_major <- Major_Genre_stack %>% filter(Year < 2020) %>% 
  group_by(Genre) %>%
  summarize(Major_National = cor(National_to_Budget_Ratio, Year))

cor_Nprofit_medium <- Medium_Genre_stack %>% filter(Year < 2020) %>%
  group_by(Genre) %>%
  summarize(Medium_National = cor(National_to_Budget_Ratio, Year))

cor_Nprofit_small <- Small_Genre_stack %>% filter(Year < 2020) %>%
  group_by(Genre) %>%
  summarize(Small_National = cor(National_to_Budget_Ratio, Year))

cor_profit <- cor_Wprofit_major %>% full_join(cor_Wprofit_medium, by = "Genre") %>%
  full_join(cor_Wprofit_small, by = "Genre") %>%
  full_join(cor_Nprofit_major, by = "Genre") %>%
  full_join(cor_Nprofit_medium, by = "Genre") %>%
  full_join(cor_Nprofit_small, by = "Genre")

cor_profit

# 
# MovieLM <- lm(Worldwide_to_Budget_Ratio ~ DistGroup + Year + Action + Adventure + Comedy + Drama + Horror + Romance,
#               data=remove_covid)
# summary(MovieLM)

# ggplot(data=Medium_Genre_stack, aes(x=Year, y=Worldwide_to_Budget_Ratio, group=Genre)) +
#   geom_line() + 
#   ggtitle("Worldwide Gross to Budget Ratio each year, per Genre: Medium Studios")+
#   scale_x_continuous(breaks = c(2000, 2010, 2020))+
#   facet_wrap(~Genre, scales = "free")
# 
# 
# ggplot(data = Genre_stack, aes(x=Genre, y=Perc_total_counts/24, group = DistGroup)) +
#   geom_bar(position = "stack", stat="identity")

# ggplot(data=Genre_stack, aes(x=Year, y=Perc_total_budget, group=Genre, DistGroup)) +
#   geom_line(aes(group = DistGroup, color =DistGroup)) + 
#   geom_point(aes(color=DistGroup)) +
#   scale_x_continuous(breaks = c(2000, 2010, 2020))+
#   facet_wrap(~Genre, scales = "free")

# ggplot(data=Genre_stack, aes(x=Year, y=Perc_total_budget, group=Genre, DistGroup)) +
#   geom_line(aes(group = Genre, color =Genre)) + 
#   geom_point(aes(color=Genre)) +
#   facet_wrap(~DistGroup, scales = "free")
# 
# ggplot(data=Genre_stack, aes(x=Year, y=Perc_total_Worldwide, group=Genre, DistGroup)) +
#   geom_line(aes(group = Genre, color =Genre)) + 
#   geom_point(aes(color=Genre)) +
#   facet_wrap(~DistGroup, scales = "free")
# 
# 
# ggplot(data=Genre_stack, aes(x=Year, y=Perc_total_counts, group=Genre, DistGroup)) +
#   geom_line(aes(group = DistGroup, color =DistGroup)) + 
#   geom_point(aes(color=DistGroup)) +
#   facet_wrap(~Genre)
# 
# ggplot(data=Genre_stack, aes(fill = Genre, x=Year, y=Perc_total_counts)) +
#   geom_bar(position = "stack", stat="identity")