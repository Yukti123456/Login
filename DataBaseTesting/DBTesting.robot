*** Settings ***
Library     DatabaseLibrary
Library     os
Suite Setup         Connect To Database     pymysql     ${DBName}       ${DBUser}       ${DBPass}       ${DBHost}       ${DBPort}
Suite Teardown      Disconnect From Database


*** Variables ***
${DBName}   Yukti
${DBUser}   root
${DBPass}   root@123
${DBHost}   localhost
${DBPort}   3306

*** Test Cases ***
#Create Person Table
 #   ${Output}=  Execute Sql String   Create table Person(id integer,first_name varchar(20),last_name varchar(20));
 #   Log To Console    ${Output}
 #   Should Be Equal As Strings    ${Output}    None


#Inserting Data in Person Table
    #Single Inserting Data
    #${insert2}=    Execute Sql String   Insert into person value(101,"Yukti","Sahu");
    #Log To Console    ${insert2}
    #Should Be Equal As Strings    ${insert2}    None

    #Multiple Inserting Data
    #${insert2}=    Execute Sql Script   ./TestData/yukti_person.sql
    #Log To Console    ${insert2}
    #Should Be Equal As Strings    ${insert2}    None

Check If Exists In DB-David
     Check If Exists In Database    Select id from person where first_name="Yukti";

Check If Not Exists In DB-David
     Check If Not Exists In Database    Select id from person where first_name="Laila";

Check query
        Check Query Statement    SELECT first_name FROM person WHERE id=101    Yukti

Check Person Table Exists in Yukti database
       Table Must Exist    person

Verify Row Count is 0
     Row Count Is 0    Select first_name from person where first_name = "Aditi";

Verify Row Count is equal to some value
    Row Count Is equal to x    Select * from person where first_name = "Yukti";    1

Verify Row Count Is Greater Than Some Value
    Row Count Is Greater Than X    Select first_name from person where first_name = "Yukti";    0

Verify Row Count Is Smaller Than Some Value
    Row Count Is less Than X    Select first_name from person where first_name = "Yukti";    2

Update Record in Database
       ${Update}=   Execute Sql String    Update Person Set first_name ="Neelam" where id = 102;
       Log To Console    ${Update}

Retrieve Records from Person Table
    @{Results}=    Query    Select * from person
    FOR    ${i}    IN    @{Results}
        Log To Console    ${i}
    END
    
Delete Records From Table
    ${Delete}=    Execute Sql String    Delete from person;
    Log To Console    ${Delete}
    Should Be Equal As Strings    ${Delete}    None