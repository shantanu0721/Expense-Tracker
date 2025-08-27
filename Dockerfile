#Stage 1 - Build the jar (Java Application Runtime) using maven

from maven:3.8.3-openjdk-17 as builder 

workdir  /app

copy . .


#create  JAR file
run mvn clean install -DskipTests=true

#Stage 2 - execute the JAR file  from above stage

from openjdk:17-alpine

workdir /app

copy --from=builder /app/target/*.jar /app/expenseapp.jar


cmd ["java", "-jar", "expenseapp.jar"]
 
