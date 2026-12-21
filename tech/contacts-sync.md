---
type: note
---
## When Contacts Stops Syncing

For more than two months in 2026, my Macs stopped sharing contacts with my iPhone. I added birthdays, addresses, and a new person. Every edit looked saved, because on that Mac it was. None of it reached [iCloud](https://en.wikipedia.org/wiki/ICloud), and nothing warned me.

The last good sync was on the day I changed the email address on my Apple Account. Apple's [page on that change](https://support.apple.com/en-us/109353) says "You won't lose access to your contacts", and I did not. It does not mention devices that are already signed in. On both Macs, the hidden settings for Contacts still held the old email address and old server names. A new user account on one of those Macs got current settings, and it synced. I cannot prove the cause, but the date and the settings both point to the email change.

I turned Contacts off and on, logged out of the Mac, and rebuilt the local contacts database. Nothing helped, because each attempt kept the old settings. What worked was signing out of the whole Apple Account and back in. As of December 2026, Apple's [sync advice](https://support.apple.com/en-us/102543) for the Mac does not list that step.

### Test it, then fix it

1. Edit one contact on the Mac.
2. Look for the edit on iCloud.com. If it never arrives, sync is broken.
3. Write down every recent edit you remember making on that Mac. iCloud may not have them.
4. Export a [Contacts archive](https://support.apple.com/guide/contacts/export-or-archive-contacts-adrbdcfd32e6/mac) as a backup.
5. Read what Apple says [signing out](https://support.apple.com/en-us/104958) removes from the Mac.
6. Sign out of the Apple Account in System Settings, then sign back in.
7. If the Mac offers to merge contacts, choose Don't Merge. The copy in iCloud then stays the only one.
8. Repeat the test.
9. Add the missing edits by hand. Do not import the archive, because it [replaces](https://support.apple.com/guide/contacts/import-contacts-adrbk1457/mac) your current contacts.

A new Mac is no protection. One of mine probably inherited the old settings through [Migration Assistant](https://en.wikipedia.org/wiki/Migration_Assistant_(Apple)).

Sync can fail in silence, so silence is no proof that it works. After any change to the account, make one small edit on each device and watch it arrive on the others.
