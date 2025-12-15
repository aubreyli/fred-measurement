#!/bin/bash
#
TRACE=/sys/kernel/tracing   # 如果不存在再 fallback
if [ ! -d "$TRACE" ]; then
    TRACE=/sys/kernel/debug/tracing
fi

echo "Using tracing directory: $TRACE"

echo "trace reset..."
# 清空 trace buffer
sudo sh -c "echo > $TRACE/trace"

echo "trace restart..."
# 打开 tracing
sudo sh -c "echo 1 > $TRACE/tracing_on"

echo "tracing 3 seconds..."
sleep 3 

echo "tracing stop..."
sudo sh -c "echo 0 > $TRACE/tracing_on"

echo "collecting data..."
sudo cat $TRACE/trace > trace_printk.log

echo "trace done"

