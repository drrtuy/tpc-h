#!/bin/bash

rm -rf ./qgen ./dists.dss
cp ../qgen ../dists.dss ./

rm -rf ../eqt/
mkdir ../eqt/

for i in {1..22}; do
  cmd="./qgen -d ${i}"
  echo $cmd
  eval $cmd > ../eqt/${i}.sql
  sed -i -e "s/\r//g" ../eqt/${i}.sql
done

rm ./qgen ./dists.dss
