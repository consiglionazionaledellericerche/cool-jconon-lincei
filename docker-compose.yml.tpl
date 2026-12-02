cool-jconon-lincei:
  image: docker.si.cnr.it/##{CONTAINER_ID}##
  mem_limit: 1g
  read_only: true
  environment:
  - LANG=it_IT.UTF-8
  - LANGUAGE=it_IT:it
  - LC_ALL=it_IT.UTF-8
  - REPOSITORY_BASE_URL=http://as4dock.test.si.cnr.it:9081/alfresco/
  - MAIL_FROM_DEFAULT=accademiadeilincei@cnr.it
  - USER_ADMIN_USERNAME=${USER_ADMIN_USERNAME}
  - USER_ADMIN_PASSWORD=${USER_ADMIN_PASSWORD}
  - SERVICE_TAGS=webapp
  - SERVICE_NAME=##{SERVICE_NAME}##
  labels:
  - SERVICE_NAME=##{SERVICE_NAME}##
  volumes:
  - ./webapp_logs:/logs
  - /tmp
  - /work/
  command: java -Dspring.profiles.active=lincei -Xmx256m -Xss512k -agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=0.0.0.0:8787 -Duser.language=it -Djava.security.egd=file:/dev/./urandom -jar /opt/selezioni-lincei.war
