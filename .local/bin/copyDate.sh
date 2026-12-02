#!/bin/bash


date=$(date +%m/%d/%Y)

wl-copy $date

dunstify -u low -i "task-past-due" Copied $date
