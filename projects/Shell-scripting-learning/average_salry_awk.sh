#!/bin/bash

salary_file="salary.txt"


awk '{ sum += $1 } END { printf("Total Salary: %d\n", sum) }' "${salary_file}"

# Your awk command goes here

awk '{ sum += $1 } END { printf("Average Salary: %d\n", sum / NR) }' "${salary_file}"