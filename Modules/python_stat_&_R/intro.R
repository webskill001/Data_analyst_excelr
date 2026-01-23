# its a comment

"Hello World!"

str = 'India'

paste('here is', str)

var1.rt = 'here'
T = 'here'
T



#Data types
a=4
class(a)

var1 = 'data'
class(var1)


#for integer + / - mention L is optional
b=4545L
class(b)

class(T)

5^2


5/2

a=4
b=3
a/b
a %/% b #gives integer division
a %% b  #gives reminder

#pre defined constants
LETTERS
letters
pi
month.name
month.abb


#build in math functions
max(45,3,67)
min(45,3,67)
sqrt(56)
abs(-5.6)


#data structure --> vectors, dataframe
#homogeneous/ heterogeneous
#vector of string
#In R indexing starts from 1.
fruits = c('apple', 'banana', 'orange')

fruits[2]
class(fruits)

arr = c(5, 4.5, 'here') 
#priority --> character, numeric, integer, logical data type
arr[1] + 6
class(arr)

arr = c(5, 4)
arr[1] +5
class(arr)


#sequence
90:100
seq(30,10,-2)
seq(4,30,3)


#repetition
rep('here',6)



#random sample
sample(1:100,4)
sample(2:10,20,replace = T)
sample(c('apple','banana','pienaple','chiku'), 7, replace = T)



#accessing index element
x=c(45,3,78,34,6,09,67,3)
x[2]
x[4:7]
x[c(2,4,6)]
x[-2]   #exclude 2nd element
x[1] = 9
x

#use month then extract 5th and 7th month name
month.name[c(5,7)]

#exclude 1st, 5th & 10th month show all remaining months
month.name





y = c(5,3,2,7,9)
y[y<5]
y[y!=2]
name = c('nitin', 'sunil', 'rakesh', 'prakash')
'sunil' %in% name
marks = c(3,6,6,8,2,90)
marks[3:10]



#sorting
sort(marks)
sort(marks, decreasing = T)
help(sort)
length(marks)

nth = paste0(1:12,c('st','nd','rd',rep('th',9)))
nth
paste(month.name,'-->',nth)



a=sample(100:199,5)
a[5]









#basic functions on vector
price = sample(1000:2000,9)
mean(price)
median(price)
mode(price)



#to get mode we need 'modeest' package
data = sample(1:5,10,replace = T)
data
mode_data = mfv(data)   #bio-model data
mode_data




