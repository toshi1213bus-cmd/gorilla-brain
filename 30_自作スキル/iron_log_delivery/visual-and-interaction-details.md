# Iron-log visual and interaction details

Open this file when the change touches a position-coded mark, a colour retirement or unification, an accordion or bottom sheet, timer digits, a toast, or a keypad.

## Position-coded marks

- Keep a visible legend beside any mark whose meaning is carried only by position or order, such as calendar stripes read left to right, and recommend against help alone; a labelled mock does not prove the mark reads on the device, and a self-evident cheat-day cross is not a precedent. If the user still chooses help alone, put decoding it without help on the device-check list.

## Colour retirement or unification

- Inventory by role, not by one colour value, before claiming a colour is retired, unified or reduced. Search every live file for the hue family in all its forms, variables, aliases, rgba and hsl, gradients, canvas and SVG fills, and mode, status and saved-state colours, and list each occurrence as changed or a deliberate exception. A zero grep for one hex proves only that value is gone. Render each page, bottom-bar mode and page-specific state where a remainder could appear, state that exact scope with its exceptions in the approved change note, reuse the wording in the delivery report and any record you update, and give a total palette count only when it includes the exceptions.

## Accordions, sheets and timer digits

- Update an accordion toggle in place instead of re-rendering the whole list, because a full re-render kills the CSS transition and the chevron never appears to rotate.

- Lock the sheet box height on the first chevron tap when a bottom anchored sheet would otherwise grow upward, and keep the accordion content growing downward.

- Compute timer digit size from the font known metric, such as DSEG `00:00` at 100px measuring 346.4px wide, and re-measure after load only to correct a drift over 2 percent.

## Toasts and keypads

- Check that a toast or overlay that must receive taps is not blocked by pointer events, and check that its button text does not wrap awkwardly.

- Check that a keypad stays above a full-screen layer and closes when that layer closes.
