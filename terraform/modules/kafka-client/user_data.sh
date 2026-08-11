#!/bin/bash

yum update -y

yum install -y java-17-amazon-corretto

cd /home/ec2-user

wget https://archive.apache.org/dist/kafka/3.9.0/kafka_2.13-3.9.0.tgz

tar -xzf kafka_2.13-3.9.0.tgz

chown -R ec2-user:ec2-user kafka_2.13-3.9.0

echo "Kafka client installed."