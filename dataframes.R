### Create vectors,matrices ,array lists and data frames with real world example
# Vector:
marks<-c(10,20,30,40)
is.vector(marks)
names(marks)<-c("Mat","Sci","Eng","Soc")
names(marks)
marks

#Matrix
sales_matrix<-matrix(
  c(12000,15000,18000,
    10000,14000,16000),
  nrow=2,
  byrow=TRUE
)
rownames(sales_matrix)<-c("Product_A","Product_B")
colnames(sales_matrix)<-c("Q1","Q2","Q3")
sales_matrix

#Array
temperature_array<-array(c(30,32,31,29,28,30,
                           33,34,32,31,30,29),
                         dim=c(2,3,2),
                         dimnames=list(
                           city=c("BNG","MYS"),
                           day=c("Mon","Tue","Wed"),
                           week=c("Week1","Week2")
                         )
)
temperature_array[2,3,2]
temperature_array[2,2,1]

#List :
employee<-list(
  name="Shruthi",
  age=18,
  department="Data Science",
  salary=75000,
  experience=2
)
employee

#Create an employees data frame
emp.data<- data.frame(
  emp.id=seq(1001:1004),
  emp.name=c("shruthi","samy","meghu","dhanu"),
  emp.salary=c(23.1,22.0,12.4,13.5),
  emp.role=c("HR","IT","OPS","MNGR"),
  #as.date is used to create the datatype of date
  join.role=as.Date(c("2020-10-09","2004-09-13","2024-05-08","2014-09-08")),
  stringasFactors=F
)

#Get the structure of the dataframe 
str(emp.data)

#summary of the dataframe
summary(emp.data)
emp.data$emp.salary

#selecting specific colmns
data.frame(emp.data$emp.name,emp.data$emp.salary)

#Add the colmn vector to the existing data frame using $ 
emp.data$location=c("BNG","MYS","CHN","DEL")

#Add a new record 
new.emp<-list(emp.id=5,
              emp.name="nishanth",
              emp.salary=10.0,
              emp.role="IT",
              join.date=as.Date("2025-01-01"),
              location="BNG")
emp.data<- rbind(emp.data$new.emp)


