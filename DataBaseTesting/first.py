import pandas as pd
a = [7,8,56,89,90,"Yukti"]
#Series Data Structure
ser = pd.Series(a,index=['a','b','c','d','e','f'],dtype='string',name='Python')
print(ser)
print(type(ser))

dict1 = {"name":['python','c','c++'],
        "age":[45,23,13,70]}
ser2 = pd.Series(dict1)
print(ser2)
s = pd.Series(12,index=[1,2,3,4,5,6])
print(s)



calories = {"day1":[560,780,45],"day2":[780,890,231],"day3":[900,90,56]}
#dataframe
df1 = pd.DataFrame(calories,index=[1,2,3])
print(df1.loc[1,'day1'])

#Series ad columns in dataframe
data = {"data1":pd.Series([1,2,3,4]),"Data2":pd.Series([1,2,3,4]),"Data3":pd.Series([1,2,3,4])}
df2 = pd.DataFrame(data)
print(df2)

num = {"A":[34,5,2,3,4],"B":[4,5,62,3,3]}
res = pd.DataFrame(num)

#add two columns n df and make a new row
#res["C"] = res["A"] + res["B"]
#print(res)

#res["new"] = res["C"]  <= 20
#print(res)
#inserting a row in between tabke which consists of three parameter i.e. location,column_name,values in columns to be inserted
res.insert(1,"python",[89,7,43,2,1])
print(res)

#slicing of existing columns to make a new col
res["python_021"] = res["A"][:3]
print(res)

#delete a col
res1 = res.pop("B")
print(res1)
print(res)
del res["python"]
print(res)

dis = {
    "A": [34, 5, 2, 3, 4],
    "B": [4, 5, 62, 3, 3],
    "C": [4, 3, 1, 3, 5]
}

d = pd.DataFrame(dis)
print(d)
d.to_csv("hello_new.csv",index=False,header=["Data1","Data2","Data3"])


read = pd.read_csv("hello.csv",nrows=2 )
print(read)
read = pd.read_csv("hello.csv",usecols=["OrderDate","Total"] )
print(read)
read = pd.read_csv("hello.csv",skiprows=[0,3,2,23] )
print(read)

read = pd.read_csv("hello.csv",index_col="OrderDate" )
print(read)
