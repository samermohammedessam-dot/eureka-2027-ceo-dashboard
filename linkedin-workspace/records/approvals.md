# Content approval records

Every approved draft gets a row. "Approved" means Samer approved the exact version; it does not mean posted.

| Approval ID | Date | Brand | Language | Draft ID / first line | Version (sha256 first 10 chars of the approved text) | QC result | Open placeholders | Medical/compliance review (IVEIN) | Approved by |
|---|---|---|---|---|---|---|---|---|---|
| | | | | | | | | | |

Get the version: `sha256sum <draft file> | cut -c1-10`.
