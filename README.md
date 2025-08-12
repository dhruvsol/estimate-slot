# Solana Slot Time Estimator

This script estimates how much time remains until a specific Solana slot occurs.
It uses the current slot from a given RPC endpoint and assumes an average slot time of **0.4 seconds**.

## Usage

```bash
bash estimate-slot.sh --url <RPC_URL> --slot <TARGET_SLOT>
```

## Example

```bash
bash estimate-slot.sh --url https://api.mainnet-beta.solana.com --slot 359837999
```

## Output

```bash
Time from now: 1d 15h 20m
```
