############week-2 practice( 19nov2026 )
5+5
10+20
50-15
5*6
100/5
2^3
20/4
#variables = its a container stores information
age <- 25
age
marks <- 85
marks
name <- "Ganesh"
name
#Perform calculations using variables
a <- 10
b <- 20
total <- a + b
total
#PRACTICAL EXERCISE 2
student <- "Ganesh"
age <- 24 
mark1 <- 80
mark2 <- 90
total <- mark1 + mark2
total
mark1 <- 58
marks
total
mark1 <- 33
total <- mark1 + mark2
total
#LESSON 3: DATA TYPES IN R
#1. Numeric = marks <- 85
#2. Character = name <- "Ganesh"
#3. Logical = passed <- TRUE
#4. Integer = age <- 25L
marks <- 85
name <- "Ganesh"
passed <- TRUE
age <- 25L
class(marks)
class(name)
class(passed)
class(age)
class
class(name)
x <- "london"
class (x)
class
#1. What does class() actually do?
#It identifies the type of information stored in a variable.
name <- "Ganesh"
class(name)
#2. Difference between 25 and 25L
x <- 25
class(x)
y <- 25L
class(y)
#LESSON 4: DATA FRAMES
##creating database 
students <- data.frame ( 
  Name <- c( "Ganesh", "Rahul", "John"),
  Age <- c( 24, 23, 25), 
  Marks <- c ( 85, 90, 75)
  )
students
students <- data.frame(
  Name = c("Ganesh", "Rahul", "John"),
  Age = c(24, 23, 25),
  Marks = c(85, 90, 75)
)
##Creating = students <- data.frame(...)
##Viewing = students

#LESSON 5: ACCESSING ROWS AND COLUMNS IN R
students
students$Name
students$Age
students$Marks
#Remember: $ means access a column using its name.

#What does [1, ] mean?
#1 = first row.
#Nothing after comma = all columns

students[2,]
students[1,]
students[3,3]
students[, 2]
students[3,3]
students[2,2]

#2. Access a particular column

students$Name
students$2
students$Age

#3. Access a particular row
students[1,]
students[1,3]

#4. Access a particular column using numbers
students[,1]
students[,3]

#5. Access a particular cell
students[2,3]
#[row, column]

#6. Display multiple rows
students[1:2,]
students$Name
students$Marks
students[1,]
students[1:3,]
students[3,]
students[1:1,]
students[1:2,]
students[2:1,]
students[3:2:1,]
students[3:1,]
students[1:1,]
students[2:1, 2]
students[1:2,3]
students[1:3, 2]
students[3,]
students$Age
students[3,]


##########20NOV2026

#LESSON 6: FILTERING DATA

#1. Understanding comparison operators
#Operator	Meaning
# >	------Greater than
# < ------Less than
# == ------	Equal to
# >=  ------	Greater than or equal
# <= ------	Less than or equal
# != -------	Not equal

students[ students$marks > 80,]
students[ students$Marks > 80, ]

students[students$Age < 25, ]
max( students$Marks)
mean( students$Marks)

#LESSON 7: More useful statistical functions

#Command	Purpose
#sum()	Adds all values
#min()	Finds smallest value
#max()	Finds largest value
#mean()	Calculates average
#median()	Finds middle value

sum(students$Marks)
min(students$Marks)
max(students$Marks)
mean(students$Marks)
median(students$Marks)

#LESSON 8: DATA VISUALISATION (GRAPHS)
#1. Bar chart
barplot(students$Marks)

#2. Add student names

#barplot()	Creates a bar chart
#names.arg	Adds names below bars
#main	Graph title
#xlab	Horizontal axis title
#ylab	Vertical axis title
#col	Changes bar colour

barplot( students$Marks,
         names.arg = students$Name,
         main = "student Marks",
         xlab ="Marks",
         ylab = "Marks",
         col = "blue")

#3. Create a pie chart
pie(students$Marks,
    labels = students$Name,
    main = "student Marks")

#Remember:
  
# <- assigns a value to a variable.
# = supplies an argument value inside a function.

hist( students$Marks,
      main = "Marks Distribution",
      xlab = "Marks", 
      col = "green")

#LESSON 9: SORTING DATA IN R

students[ order( students$Marks), ]

#3. Compare them

#Symbol	Name	Main purpose
#[ ]	Square brackets	Select data
#( )	Round brackets	Execute functions
#{ }	Curly brackets	Group multiple commands

#LESSON 10: IMPORTING DATA INTO RSTUDIO

#3. Create a CSV file for practice

write.csv(students, "students.csv", row.names = FALSE)

#Code	Meaning
#write.csv()	Creates a CSV file
#students	Your data frame
#"students.csv"	File name
#row.names = FALSE	Prevents extra row numbers

#4. Import the CSV file

new_students <- read.csv( "students.csv")
new_students

write.csv (students, "students.csv")
rm(students)
Bstudents
students <- read.csv ( "students.csv")
students
str(students)
summary(students)
head(summary)
head(students)
head( students, 2)
head ( students, 1)
str(students)

#Question 3: Which command saves your student table?
#write.csv()
#Question 4: Which command imports a CSV file?
#read.csv()

sales <- read.csv( file.choose())
sales
view(sales)
View(sales)
nrow(sales)
ncol(sales)
colnames(sales)
head(sales)
tail(sales)
str(sales)

sales[sales$Region == "London", ]
#Explanation:
#sales = your dataset.
#$Region = access the Region column.
#== = checks whether something is equal.
#"London" = the location we want.
#[ ] = selects matching rows.

sales[ sales$Unitprice > 500, ]
sales[ sales$Quantity > 5, ]
sales [ sales$OrderStatus = "completed"]  
sum ( sales$OrderStatus == "Completed")

#Use == to compare values.
#sales[sales$Region == "Manchester", ]

#Use square brackets [ ] to select rows.
#sales[sales$Quantity == 3, ]

sales[ sales$Region == "London", ]
sales [ sales$UnitPrice > 500, ]
sales [ sales$Quantity > 5, ]

#LESSON 12: COUNTING AND FINDING UNIQUE VALUES
#1. Count different products
length(unique(sales$Product))

#2. Display product names
unique(sales$Product)

#3. Count orders for each product
table(sales$Product)

#4. Count orders by region
table( sales$Region)

#5. Count completed and cancelled orders
table ( sales$OrderStatus)

table( sales$Product )

#Important:
#Business question	R command
#Most popular product =	table(sales$Product)
#Orders by region =	table(sales$Region)
#Different products =	length(unique(sales$Product))
#Completed orders =	table(sales$OrderStatus)
#Least popular product =	table(sales$Product)

#LESSON 13: SALES REVENUE ANALYSIS

#3. Create a new revenue column
sales$Revenue <- sales$Quantity * sales$UnitPrice
sales$Revenue
head(sales)
tail(sales)

#5. Calculate total revenue
sum(sales$Revenue)

#6. Calculate average order revenue
mean(sales$Revenue)

#7. Find the highest order revenue
max(sales$Revenue)
#8. Find the lowest order revenue
min(sales$Revenue)

#LESSON 14: REVENUE AFTER DISCOUNT
#Step 1: Calculate original revenue
sales$Revenue <- sales$UnitPrice * sales$Quantity
sales$Revenue

#Step 2: Calculate revenue after discount
sales$FinalRevenue <- sales$Revenue * ( 1 - sales$DiscountPct /100)
sales$FinalRevenue

#Step 3: Calculate total revenue after discounts
sum(sales$FinalRevenue)

mean(sales$FinalRevenue)
max(sales$FinalRevenue)

#===============================================================
#   DAY - 2 : R-STUDIO PRACTICE - 28/NOVEMBER/2026
#===============================================================

#SECTION 1: BASIC CALCULATIONS

25 + 35
100 - 45
12*8
100/4
3^3

#LESSON 2: VARIABLES

student <- "Ganesh"
age <- 27
marks <- 90
total <- marks + age
total

#LESSON 2: VARIABLES

#Data type	Example	Meaning
#Numeric	50	Numbers
#Integer	50L	Whole numbers
#Character	"London"	Text
#Logical	TRUE	True or false

#LESSON 4: DATA FRAMES

products <- data.frame( 
  Product = c("Laptop", "Phone", "Tablet" ), 
  Price = c( 800, 500, 300),
  Quantity = c(2,3,4)
  )
products

#LESSON 5: SELECTING ROWS AND COLUMNS

products[1,]
products[,2]
products[3,]
products[2,]
products[3,2]
products$price
products$Price
products$Quantity

#Difference between brackets
#Symbol	Purpose
#[ ]	Select data
#( )	Execute functions
#{ }	Group multiple commands

#LESSON 6: FILTERING DATA

#Operator	Meaning
#==	Equal to
#>	Greater than
#Less than
#>=	Greater than or equal
#<=	Less than or equal
#!=	Not equal

products[products$Cost>400,]
products[products$Price>400,]
products[products$Price<500,]
products[products$Quantity==3,]
products[products>2,]
products[products$Quantity>2]
products[products$Quantity>2,]

#LESSON 7: STATISTICAL FUNCTIONS

#Function	Purpose
#sum()	Total
#mean()	Average
#median()	Middle value
#max()	Highest
#min()	Lowest

#Create a vector:
numbers <- c(10,20,30,40,50)
numbers
sum(numbers)
mean(numbers)
median(numbers)
max(numbers)
min(numbers)

#LESSON 8: DATA VISUALISATION

#1. Bar chart

barplot(products$Price)

#2. Pie chart

pie(products$Quantity)

#3. Histogram

hist(products$Price)

#Add titles and colours

barplot (
  products$Price,
  names.arg = products$Product,
  main = "Product Price",
  xlab = "Products",
  ylab = "Price",
  col = "blue"
)

#Important graph arguments

#Argument	Meaning
#main	Graph title
#xlab	X-axis title
#ylab	Y-axis title
#col	Colour
#names.arg	Names below bars

#LESSON 9: SORTING DATA

#Ascending order

products[order(products$Price),]
products[order(products$Price,increasing = TRUE),]
products[order(products$Price),]

#Descending order

products[order(products$Price, decreasing = TRUE),]

#LESSON 10: IMPORTING CSV FILES

#Import a CSV file

sales <- read.csv(file.choose())

#Save a CSV file

write.csv(sales, "sales.csv",row.names = FALSE)

#Important commands

#Command	Purpose
#read.csv()	Import CSV
#write.csv()	Export CSV
#file.choose()	Select a file
#View()	View dataset
#head()	First six rows
#tail()	Last six rows
#str()	Dataset structure
#summary()	Statistical summary
#nrow()	Count rows
#ncol()	Count columns
#colnames()	Display column names

write.csv(students)

write.csv(products)
head(products)
ncol(products)
nrow(products)

#LESSON 11: UNIQUE VALUES AND COUNTING

#1. Display unique products

unique(sales$Product)
unique(products)

#2. Count unique products

length(unique(sales$Product))

length(unique(products$Quantity))

#3. Count orders per product

table(sales$Product)
table(products$Product,Quantity)

#4. Count orders by region

table(sales$region)
table(sales$Region)

#5. Count order statuses

table(sales$OrderStatus)

#LESSON 12: SALES REVENUE

#Create a revenue column

sales$Revenue <- sales$Quantity * sales$UnitPrice

#Calculate total revenue

sum(sales$Revenue)

#Calculate average revenue

mean(sales$Revenue)

#Find highest revenue

max(sales$Revenue)

#Find lowest revenue

min(sales$Revenue)

#Question	  Answer

#What is revenue?=Quantity × Unit Price
#Multiplication operator =	*
#Total revenue =	sum(sales$Revenue)
#Average revenue =	mean(sales$Revenue)
#Highest revenue =	max(sales$Revenue)

#LESSON 13: REVENUE AFTER DISCOUNT

#Example:
  
#Quantity: 4
#Unit price: £150
#Discount: 10%

#Step 1: Original revenue





