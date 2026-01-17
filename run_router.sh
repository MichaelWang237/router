cargo run -- \
--vllm-pd-disaggregation \
--prefill http://sprc00.csl.illinois.edu:8000 \
--decode http://sprc01.csl.illinois.edu:8000 \
--decode http://sprc03.csl.illinois.edu:8000 \
--prefill-policy cache_aware \
--decode-policy cache_aware \
--host 0.0.0.0 \
--port 8100 \
--cache-threshold 0.2 \
--balance-abs-threshold 5 \
--balance-rel-threshold 1.5 \
--log-level debug

# --decode http://sprc01.csl.illinois.edu:8000 \
# vllm-router \
# --vllm-pd-disaggregation \
# --prefill http://sprc00.csl.illinois.edu:8000 \
# --decode http://sprc03.csl.illinois.edu:8000 \
# --host 0.0.0.0 \
# --port 8000 \
# --log-level debug

# vllm-router \
# --vllm-pd-disaggregation \
# --prefill 192.17.100.187:8000 \
# --decode 192.17.101.39:8000 \
# --host 0.0.0.0 \
# --port 8000 \
