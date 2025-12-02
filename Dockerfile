# Dockerfile – dành cho Java Servlet + JSP (Tomcat)
FROM tomcat:10.1-jdk21

# Xóa webapps mặc định của Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file WAR của bạn vào (Eclipse tự sinh ra trong thư mục WebContent → build thành .war)
COPY NganTTTPC09942_assignment.war /usr/local/tomcat/webapps/ROOT.war
# Hoặc nếu bạn xuất thủ công từ Eclipse:
# COPY NganTTTPC09942_assignment.war /usr/local/tomcat/webapps/ROOT.war

# Mở port 8080
EXPOSE 8080

# Tomcat tự chạy
CMD ["catalina.sh", "run"]