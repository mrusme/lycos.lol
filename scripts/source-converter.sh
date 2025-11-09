#!/bin/sh

cat "$@" | sed 's/https\{0,1\}:\/\/\(www\.\)\{0,1\}\([^\/]*\).*/\2/' | while read domain 
do 
  printf "%s '%s%s%s'\n" "-" '(.*\.)?' "$domain" '$'
done
