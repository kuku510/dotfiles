pidwait() {
	local PID=$1
	while kill -0 "$PID" 2>/dev/null; do
		sleep 3
	done
}
