#!/usr/bin/env bash

URL=$1

if [ "$URL" == "" ] ; then
  echo -e "\033[05;31m########################################\033[00;37m"
  echo "Digite uma url como argumento"
  echo "Ex: ./parsingsites.sh www.google.com"
  echo -e "\033[05;31m########################################\033[00;37m"
else
  echo -e "\033[01;32m########################################\033[00;37m"
  wget -q $URL
  grep href index.html | cut -d "/" -f3 | grep "\." | cut -d '"' -f 1 | grep -v "<li" | sort -u | grep "." > lista
  echo -e "\033[00;35m########################################\033[00;37m"
  echo -e "\033[00;33mBuscando Hosts\033[00;37m!"
  echo -e "\033[00;35m########################################\033[00;37m"
  for host in $(cat lista) ; do
    echo "$host"
  done
  echo -e "\033[00;35m########################################\033[00;37m"
  echo -e "\033[00;33mResolvendo Hosts\033[00;37m"
  echo -e "\033[00;35m########################################\033[00;37m"
  for subdomain in $(cat lista) ; do
    host $subdomain >> lista1
  done
  grep has lista1 > lista_$URL
  cat lista_$URL
  rm index.html
  rm lista1
  echo -e "\033[00;35m########################################\033[00;37m"
  echo -e "\033[00;34mDeseja salvar resultado em arquivo ?(y/n)\033[00;37m"
  echo -e "\033[00;35m########################################\033[00;37m"
  read resp
  if [ "$resp" == "y" ] || [ "$resp" == "Y" ] ; then
    rm -f logparsing_$URL
    echo "===== Lista antes do resolving =====" >> logparsing_$URL
    cat lista >> logparsing_$URL
    echo "=====    Lista Resolvida      ======" >> logparsing_$URL
    cat lista_$URL >> logparsing_$URL
    path=$(pwd)
    echo -e "\033[00;32mLista salva em $path/logparsing_$URL\033[00;37m"
  fi
  rm lista_$URL
  rm lista
fi
