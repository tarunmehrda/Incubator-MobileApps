The emulator hasn't started yet because the app is still being built. I'll check the build itself.

The app has just been built, and the emulator starts by itself now. To make it faster, I'll close the build helper that I started, because it still holds 2.5 GB of memory.

The security check is done. It found **three small problems, no big ones**, and all three are fixed. **Nothing is uploaded yet.**

| Problem | Now |
|---|---|
| If a photo couldn't be read, the app kept a copy | The copy is deleted straight away |
| If you closed the app before saving, the photo stayed on the phone | It's deleted the next time you open the app, once it's an hour old |
| Android could copy letters to a new phone | The app now tells Android not to copy them |

**If you change phones, your letters don't move with you.** This matches the app's promise that letters never leave the phone.

The two helpers also found:
- **Back while saving:** pressing Back at that moment could delete the letter's photo. This is fixed.
- **A mistake in my test list:** ticking a bill as done cancels its reminder. The list now says to remove the tick again.

**Tests:** all 85 pass. On the emulator, the first version of the photo fix worked: the unsaved photo was deleted and the saved one stayed. The same test with the final version is still running, and I'll check its result before I upload anything.

**Your testers:** the app on GitHub is still the old one from 25 December. Wait for the new download before you give it to them. Then use the test list [a file outside this repository], which has five tasks and three questions in English and Hindi. It takes about 10 minutes per person.

If you want to read the reports, here are the [security report](../security-reviews/sec_review_2026-12-28T17-02-03Z_452d464.md) and the [list of fixes](../security-reviews/sec_review_2026-12-28T17-02-03Z_452d464_remediations.md). AOSSIE asks for both. If you upload, they become public, and so does the log of our chat about this work, with private details removed.
