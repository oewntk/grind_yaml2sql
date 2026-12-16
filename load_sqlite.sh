#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source ../define_build.sh

# C O L O R S

source define_colors.sh

# F I L E S

sqlite=oewn-${TAG}-sqlite-${BUILD}.sqlite
sqlitezip=${sqlite}.zip

# M A I N

echo -e "${Y}load ${TAG}${Z}"

pushd sql >/dev/null
echo -e "${M}yaml2sql/sql${Z}"

rm -fR temp-sqlite
mkdir -p temp-sqlite
unzip oewn-"${TAG}"-sqlite-"${BUILD}".zip -d temp-sqlite

pushd temp-sqlite >/dev/null
  sed -i -r 's/sqlite3 (.*)$/sqlite3 -bail \1 2>>LOG || echo -e "${R}FAILED ${sqlfile}${Z}"/g' restore-sqlite.sh 
  chmod +x restore-sqlite.sh
  ./restore-sqlite.sh -y -d "${sqlite}"

  zip "${sqlitezip}" "${sqlite}"

  mv "${sqlite}" ../
  mv "${sqlitezip}" ../
popd >/dev/null

T=${G}
[ -e "${sqlite}" ] || T=${R}
echo -e "${T}${sqlite}${Z}"
  
T=${G}
[ -e "${sqlitezip}" ] || T=${R}
echo -e "${T}${sqlitezip}${Z}"

popd >/dev/null
