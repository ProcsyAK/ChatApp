FROM openjdk:24-jdk
ADD target/mychatapp.jar mychatapp.jar
ENTRYPOINT ["java","-jar","/mychatapp.jar"]