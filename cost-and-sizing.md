# Cost and instance sizing

## Cost warning
ALB, NAT Gateway, EC2 runtime, EBS, public IPv4 addresses and data transfer can incur charges. Review current regional prices, set a budget alert and destroy the stack after testing. Removing local files does not remove deployed AWS resources.

## Sizing method
The default `t3.micro` is an illustrative starting point, not a claim that it fits every Java workload. For a real sizing decision:
1. Define normal/peak request rates, latency objectives and availability requirements.
2. Measure CPU, memory pressure, network throughput, latency and errors under representative load.
3. Review CloudWatch metrics and application-level telemetry.
4. Compare candidate instance families and sizes, then benchmark.
5. Recheck performance under peak load and failure scenarios.

## Optimization opportunities
- Stop/destroy non-production environments when idle.
- Right-size EC2 using measured utilization.
- Consider Graviton only after compatibility checks and benchmarking.
- Consider Savings Plans only for stable, predictable usage.
- Review NAT data processing and evaluate VPC endpoints where they reduce total cost.
- Remove unused load balancers, IPs, snapshots and unattached volumes.

Do not claim a specific percentage of savings without baseline and post-change measurements. This repository documents an evaluation method; it contains no fabricated utilization data.
