echo "trace reset..."
sudo trace-cmd reset
echo "trace restart..."
sudo trace-cmd restart
echo "tracing 1 seconds..."
sleep 10 
echo "tracing stop..."
sudo trace-cmd stop
echo "collecting data..."
sudo trace-cmd show > trace_printk.log
echo "trace done"
