# VmTicketSpring

Java 25, Maven, Spring Boot 4.1.1. Single module. Package root com.vmticket.

## Checks

- API: mvnw.cmd verify from this directory
- Web: npm test in the sibling repo ../VmTicketSpringWeb

## Roles

AGENT, MANAGER, and ADMIN only. Ticket delete is a soft delete.

## Agent rules

Standing rules and the verifier live under .cursor/. The user-tester lives under ../VmTicketSpringWeb/.cursor/. Those files win when this page and a rule disagree.
