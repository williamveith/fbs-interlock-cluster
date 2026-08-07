# Architecture

## Overview

The FBS Interlock Cluster provides high availability for
fbs-interlock-gateway.

Three independent gateway hosts run identical gateway configurations.

A virtual IP address is owned by exactly one host at a time.

Keepalived performs node election and transfers the virtual IP when
the active gateway becomes unavailable.

## Nodes

The initial production architecture consists of three nodes:

| Node | Priority |
|------|----------|
| GW1  | 150 |
| GW2  | 100 |
| GW3  | 50 |

## Normal Operation

GW1 owns the virtual IP.

GW2 and GW3 remain available as standby gateways.

## Failure

If GW1 becomes unavailable, GW2 assumes ownership of the virtual IP.

If both GW1 and GW2 are unavailable, GW3 assumes ownership.

## Gateway Independence

Each node runs an ordinary released version of
fbs-interlock-gateway.

The gateway software does not perform leader election or communicate
with other cluster members.

## State

The gateway's runtime status cache is local and disposable.

Persistent configuration and TLS credentials must be identical across
cluster members.
