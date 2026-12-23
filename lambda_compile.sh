#!/bin/sh

yum install -y python3.11
python3.11 -m venv /tmp/venv
/tmp/venv/bin/pip install --upgrade pip setuptools
/tmp/venv/bin/pip install -e .
cp -r /tmp/venv/lib/python3.11/site-packages/. ./aws_lambda_libs
cp -r /tmp/venv/lib64/python3.11/site-packages/. ./aws_lambda_libs
