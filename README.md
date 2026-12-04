# hxtDatePicker

A date field with a drop-down calendar, and a calendar for a card, for
HyperXTalk. One script-only stack: no widget, no external.

![The demo stack in dark mode](docs/demo-dark.png)

```
start using stack "hxtDatePicker"

hxtCreateDateField "Due", "20,20,190,48"
put the result into tField
set the hxtMinDate of tField to "today"

on hxtDateChanged pDate      -- yyyy-mm-dd, or empty
   put pDate into field "Chosen"
end hxtDateChanged
```

Open `demo.hyperxtalkscript` to try it. The properties, messages and keys
are listed at the top of `hxtdatepicker.hyperxtalkscript`.

## What it does

- Type or pick: the field takes a typed date (system day/month order,
  yyyy-mm-dd, month names, "today", "tomorrow") and has a calendar button.
  The Down arrow opens the calendar too.
- The date is shown with the month as a word (3 Dec 2026) by default, so
  that it cannot be misread; `hxtDate` is always yyyy-mm-dd.
- Keyboard: arrows, Page Up/Down (Shift for years), Home/End, Return or
  Space, Escape. A focus ring shows where the keyboard is.
- The title steps out to months and then years, for far-off dates.
- Today is ringed and has a button; `hxtMinDate` and `hxtMaxDate` dim what
  cannot be chosen.
- A typed date that is wrong is kept, outlined in red, and reported with
  `hxtDateInvalid`.
- Light and dark mode, month and weekday names from the system, first day
  of the week settable.

## Tests

`tests/run.sh` runs the headless checks and writes snapshots to
`tests/out`; `tests/run-window.sh` opens the demo in a real window and has
it click its own controls. Both need a built HyperXTalk IDE engine
(`HXT_ENGINE`).

## Limits

The drop-down is drawn on the card, so it cannot reach outside the window.
A widget's own code is not told about key presses or focus in this engine
(those events are switched off), so it could not handle keyboard navigation
itself. That is why this is a script library and not a widget.

## Licence

MIT. See `LICENSE`.
