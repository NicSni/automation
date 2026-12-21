#!/usr/bin/env bash

grep -E '^[0-9-]+ [0-9]+ ERROR ' \
	logs/database.log > reports/errors.txt
