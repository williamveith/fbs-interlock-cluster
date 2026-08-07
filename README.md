# FBS Interlock Cluster

High-availability deployment and management for
[fbs-interlock-gateway](https://github.com/williamveith/fbs-interlock-gateway).

## Purpose

This project provides high availability for multiple independent
FBS Interlock Gateway instances.

The gateway application itself remains a standalone single-node
application and is not aware that it is participating in a cluster.

## Architecture

FBS communicates with a single virtual IP address.

Multiple gateway hosts run the FBS Interlock Gateway. Keepalived
determines which host owns the virtual IP.

Example:

                 FBS
                  |
                  |
                 VIP
                  |
        +---------+---------+
        |         |         |
       GW1       GW2       GW3
       150       100        50
        |         |         |
        +---------+---------+
                  |
             Shelly Fleet

## Project Responsibilities

### fbs-interlock-gateway

- FBS request handling
- Shelly communication
- HTTP/HTTPS
- mTLS
- authentication
- device configuration
- Admin UI
- gateway health

### fbs-interlock-cluster

- cluster configuration
- gateway deployment
- virtual IP management
- Keepalived
- node health monitoring
- automatic failover
- cluster verification
- cluster upgrades

## Design Principle

The FBS Interlock Gateway does not contain clustering logic.

This project treats released versions of fbs-interlock-gateway as
deployable components.
