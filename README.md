# Foundry Testing

Writing tests for a small Bank contract with Foundry.

## What Is Tested

- User can deposit ETH and balance updates.
- Deposit with zero ETH reverts.
- Owner can withdraw all ETH.
- Non owner withdraw reverts.

## Run

```
forge install foundry-rs/forge-std
forge test -vv
```

## What I Understood

`setUp` runs before every test. `vm.deal` gives test ETH to an address, `vm.prank` makes the next call from another address, and `vm.expectRevert` checks that a call fails with the right message.
