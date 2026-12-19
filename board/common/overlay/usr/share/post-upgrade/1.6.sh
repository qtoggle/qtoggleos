#!/bin/bash

CONF=/data/qtoggleserver/etc/qtoggleserver.conf

# qtoggleserver.conf: put the serial_number attribute in the General group, unless it already has a group or order
test -f ${CONF} || exit 0
awk '
    /"name": *"serial_number"/ {in_attr = 1; has_group = 0}
    in_attr && /"(group|order)"/ {has_group = 1}
    in_attr && /^[[:space:]]*}/ {
        if (!has_group) {
            print indent "\"group\": \"General\""
            print indent "\"order\": 160"
        }
        in_attr = 0
    }
    in_attr {match($0, /^[[:space:]]*/); indent = substr($0, 1, RLENGTH)}
    {print}
' ${CONF} > ${CONF}.tmp && cat ${CONF}.tmp > ${CONF}
rm -f ${CONF}.tmp
