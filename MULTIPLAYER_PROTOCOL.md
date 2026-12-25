# World command protocol (local foundation)

This document defines the deterministic command boundary used by the local prototype. It is a protocol foundation, not an online multiplayer implementation.

## Authority model

- A single world authority assigns the accepted world revision.
- A command is accepted only when its `base_revision` equals the current world revision.
- The authority applies the command, increments the revision, persists the state, then may broadcast the accepted command to connected peers.
- A stale command is rejected with `revision_conflict`; a client must refresh state and decide whether to submit a new command.
- Clients never directly overwrite another client's state.

## Command envelope

Every command contains:

- `command_id`: stable idempotency key.
- `world_id`: target world.
- `actor_id`: identity of the command author.
- `sequence`: actor-local sequence number.
- `base_revision`: world revision the author edited.
- `kind`: explicit operation name.
- `payload`: operation-specific serializable data.

## Implemented operations

- `terrain_height_set`: set or clear one bounded terrain cell's height delta.
- `entity_plant`: add a player-created entity at a world cell.
- `entity_remove`: remove a player-created entity or mark a generated entity as removed.
- `entity_harvest`: remove a nearby tree and increment the actor world inventory exactly once.
- `entity_build_fence`: spend two wood units to create a persistent fence structure.

## Reliability rules

- Repeated command IDs are idempotent and do not increment the world revision or duplicate harvested resources.
- Unknown commands, invalid cells, wrong-world commands, insufficient resources, and stale revisions are rejected.
- World revision and a bounded recent command-ID history are saved with the world.
- Generated baseline data remains separate from accepted player mutations.

## Not implemented yet

- Network transport, matchmaking, accounts, server hosting, authentication, encryption, and peer discovery.
- A production authority service or offline conflict merge.
- Cross-device synchronization and multi-client integration tests.

No paid service or external backend is required for this local command foundation.
