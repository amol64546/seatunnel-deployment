FROM apache/seatunnel:2.3.13

ENV SEATUNNEL_HOME=/opt/seatunnel
ENV MVN_BASE_URL=https://repo1.maven.org/maven2

WORKDIR "$SEATUNNEL_HOME"

RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/org/apache/flink/flink-sql-connector-tidb-cdc/3.3.0/flink-sql-connector-tidb-cdc-3.3.0.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/org/apache/flink/flink-core/1.17.2/flink-core-1.17.2.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/org/apache/hive/hive-jdbc/4.0.1/hive-jdbc-4.0.1.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/cn/com/kingbase/kingbase8/8.6.0/kingbase8-8.6.0.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/org/neo4j/driver/neo4j-java-driver/5.27.0/neo4j-java-driver-5.27.0.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/com/oceanbase/oceanbase-client/2.4.16/oceanbase-client-2.4.16.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/net/postgis/postgis-jdbc/2024.1.0/postgis-jdbc-2024.1.0.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/org/apache/phoenix/phoenix-queryserver-client/6.0.0/phoenix-queryserver-client-6.0.0.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/net/snowflake/snowflake-jdbc/3.24.2/snowflake-jdbc-3.24.2.jar"
RUN wget -P "$SEATUNNEL_HOME/lib/" "${MVN_BASE_URL}/com/vertica/jdbc/vertica-jdbc/24.2.0-0/vertica-jdbc-24.2.0-0.jar"