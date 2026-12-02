# Project architecture

The architecture shared by everyone who works on this project. It is written from the approved proposal, before the first work item that builds; the `criterio` role drafts it with the `arquitecto` agent and whoever decides approves it. Short: what does not fit on one page goes in a separate document in this folder.

## What for

To be completed. What it solves, in two lines, and the link to the approved proposal.

## Pieces and how they talk

To be completed. Each piece in one line and, between them, what they pass to each other and through where.

## Technology

To be completed. Languages, frameworks and services, with the reason for each one if it is not obvious.

## Shared data

To be completed. Which data is used by more than one piece, where it is stored and who can change it.

## Access and secrets

To be completed. Who gets in and how; where the keys live (never in this repository).

## Connections with the systems the company already has

To be completed. Each existing system it talks to, in which direction and with what permission.

## Limits

To be completed. What the system does not do, how much it has to withstand and what is left out on purpose.

## How it changes

Changing this document (or any file in `docs/architecture/`) is a critical change: a work item of its own, approved by whoever decides, and the areas it touches are told.

The areas, their folders and their interfaces are in `.ingol/policies/distribution.yaml` (the area plan); this document holds the reason for the split. The tests of each interface live in the interface's folder.

## Approval

To be completed. Who approved, when and in what words.
