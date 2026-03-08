data(births)

?births

glimpse(births)

births$weight

ggplot(data = births, aes(x = visits, y = weight)) + 
  geom_point()

?ggplot

births <- births %>%
  mutate(weight_oz = weight * 16)

births <- births %>%
  mutate(older_father = m_age < f_age)

data(births14)

?births14

ggplot(data = births14, aes(x = gained, y = weight)) + 
  geom_point()

births14 <- births14 %>%
  mutate(weight_kg = weight / 2.205)

mean(births14$weight_kg)

births14 <- births14 %>%
  mutate(older_father = mage < fage)

loan50 <- read_csv(file.choose())

ggplot(loan50, aes(x = loan_amount))+
  geom_histogram(bins = 10, fill = "blue", color = "black")+
  labs(x = "loan Amount (USD)", 
       y = "Frequency", 
       title = "Distribution of Loan Amounts Recieved from Lending Club")

ggplot(loan50, aes(x = loan_amount))+
  geom_boxplot()+
  labs(x = "Loan Amount (USD", 
       title = "Distribution of Loan Amounts Recieved from Lending Club")+
  theme(axis.text.y = element_blank(),
        axis.ticks.y = element_blank())

summary(loan50$loan_amount)

mean(loan50$loan_amount)

median(loan50$loan_amount)

sd(loan50$loan_amount)

IQR(loan50$loan_amount)

ggplot(loan50, aes(x = loan_amount, y = homeownership)) + 
  geom_boxplot() +
  labs(x = "Loan Amount (USD)", 
       y = "Homeownership Type", 
       title = "Distribution of Loan Amounts Received from Lending Club by Homeownership Type")

loan50$homeownership == "rent"

table(loan50$homeownership)
prop.table(table(loan50$homeownership))

ggplot(loan50, aes(x = homeownership)) + 
  geom_bar() + 
  labs(x = "Homeownership Type",
       title = "Distribution of Homeownership Types for 50 Lending Club Loans")

ggplot(loan50, aes(x = total_credit_limit))+
  geom_histogram(bins = 10, fill = "red", color = "black")+
  labs(x = "Total Available Credit", 
       y = "Frequency", 
       title = "Distribution of Available Credit from Lending Club")

?loan50

ggplot(loan50, aes(x = total_credit_limit))+
  geom_boxplot()+
  labs(x = "Total Available Credit", 
       title = "Distribution of Available Credit from Lending Club")+
  theme(axis.text.y = element_blank(),
        axis.ticks.y = element_blank())

mean(loan50$total_credit_limit)

median(loan50$total_credit_limit)

sd(loan50$total_credit_limit)

IQR(loan50$total_credit_limit)

ggplot(loan50, aes(x = total_credit_limit, y = homeownership)) + 
  geom_boxplot() +
  labs(x = "Total Available Credit", 
       y = "Homeownership Type", 
       title = "Distribution of Available Credit by Homeownership Type from Lending Club")

prop.table(table(loan50$loan_purpose))

ggplot(loan50, aes(x = loan_purpose)) + 
  geom_bar() + 
  labs(x = "Loan Purpose Type",
       title = "Distribution of Loan Purpose Types for 50 Lending Club Loans")+
  theme(axis.text.x = element_text(angle = 45, vjust = 0.5, hjust = 0.5))
