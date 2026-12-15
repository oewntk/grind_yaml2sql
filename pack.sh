#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -e

# P A R A M S

source ../define_build.sh

dbdir=$1
[ "$#" -eq 0 ] || shift
if [ -z "${dbdir}" ]; then
  dbdir=sql
fi

# C O L O R S

source define_colors.sh

# M A I N

echo -e "${C}packing ${Y}${TAG}${Z}"
echo "ant pack with dbtag=${TAG}"
ant -f make-dist-sql.xml -Ddbdir="${dbdir}" -Ddbtag="${TAG}" -Dversion="${BUILD}"

