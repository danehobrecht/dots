---
name: recordkeep
description: Keep the user's self-employment records for taxes. Adds or corrects income, expense, and tax payment entries in the yearly ledger, then reports totals, gaps, and the next estimated tax date. Updates the ledger in place.
argument-hint: "What was paid or received? (amount, date, who, what for)"
disable-model-invocation: true
---

The user does freelance work as a sole proprietor. This skill keeps the records the IRS expects for that work, so filing is a matter of handing over one folder. The basis is the IRS page "Manage taxes for your gig work": https://www.irs.gov/businesses/small-businesses-self-employed/manage-taxes-for-your-gig-work. In short:

- All income counts, with or without a Form 1099. Net self-employment earnings of $400 or more in a year must be filed, on Schedule C and Schedule SE.
- Receipts for expenses back up deductions.
- Estimated tax is paid four times a year with Form 1040-ES.

This skill records and adds up. It does not give tax advice. What is deductible, and how much to pay each quarter, is for the user or their tax preparer to decide.

## Where records live

Each client has a folder, `~/Documents/work/<client>/`, in the home folder on the user's own computer (in a VM that shares it, the shared copy). Its records are in `records/` there:

- `records/<year>.csv`, one ledger per tax year, by the date money moved.
- `records/recurring.csv`, the charges and payments that repeat (see Recurring).
- `records/receipts/`, one file per receipt or invoice, named `<date>-<party>-<amount>.<ext>`, for example `2026-11-21-squarespace-14.00.pdf`.

If the user's arguments name a client or path, use it. Otherwise, if only one client has a `records/` folder, use it. Otherwise ask. An expense shared by several clients, such as a subscription, goes in the ledger of the client it mostly serves, with a note saying so.

## The ledger

A CSV file with this header:

```
date,kind,amount,party,client,category,business_percent,receipt,note
```

- `date`: when the money moved, as `YYYY-MM-DD`.
- `kind`: `income`, `expense`, or `tax` (an estimated tax payment made, say to which agency in the note).
- `amount`: US dollars with cents, no sign, no `$`: `14.00`.
- `party`: who paid or was paid.
- `client`: the client folder's name.
- `category`: short and reused: check the existing categories before adding one.
- `business_percent`: for expenses, the share used for business, 0 to 100. Empty means not decided yet. Leave it empty for income and tax.
- `receipt`: the file name in `receipts/`, or empty.
- `note`: anything a preparer would ask about, such as what a payment covers.

No field may contain a comma; use a semicolon in notes. That keeps the file readable by `awk`, a spreadsheet, or a person in an editor.

## Recurring

`records/recurring.csv` lists what repeats, so nothing is forgotten. Its header:

```
next,every,kind,amount,party,category,business_percent,note
```

- `next`: the date of the next charge or payment, as `YYYY-MM-DD`. Empty means the user has not said yet.
- `every`: `month` or `year`.
- The other fields are as in the ledger, and fill in the ledger row.

On each run, for every line whose `next` is today or earlier, ask the user whether it was paid, and the amount if it may have changed. Once they confirm, add the ledger row and move `next` ahead by one `every`; a day past the end of a month becomes that month's last day. If it has stopped, delete the line. When the user reports a new repeating charge, add a line.

## Costs to ask about

When creating a year's ledger, and when setting up a new client folder, ask about each of these, and record what the user says (in the ledger, and in `recurring.csv` if it repeats). Skip what `recurring.csv` already lists.

- Internet and phone plans, and the share used for the work.
- Software and subscriptions used for the work.
- A computer or equipment bought for the work. A large purchase is handled differently from a monthly bill; note it for the preparer.
- Driving for the work: a mileage log (date, miles, purpose), parking, and tolls.
- Meals with clients about the work (usually only 50% counts).
- A home office used regularly and only for business.
- Fees from payment apps, and any Form 1099-K or 1099-NEC received.
- Estimated tax payments, as `tax` rows.

An expense paid before the work began gets a note saying so; the preparer decides whether it counts.

## Running it

1. Find the ledger (see above). Read it and `recurring.csv` in full. If this year's file does not exist, create it with the header and go through Costs to ask about.
2. Go through the recurring lines that are due (see Recurring).
3. Add what the user reports, one row per payment, in date order. Correct a wrong row in place. Never delete a row unless the user says it is wrong; never rewrite the file from memory.
4. Ask for anything missing that the row needs: date, amount, or party. Do not guess them.
5. If the user gives a receipt, copy it into `receipts/` under the naming rule and fill in `receipt`.
6. Report, briefly:
   - Income, expenses, deductible expenses (amount times `business_percent`), and net, for the year.
   - Income in each estimated tax period.
   - Rows with no receipt, or an expense with no `business_percent`.
   - The next estimated tax due date, and whether net has reached $400.
   - Recurring lines due in the next 30 days, and any with no `next` date.

Totals for one year (an empty `business_percent` counts as 0 until decided):

```sh
awk -F, 'NR > 1 {
  if ($2 == "income") income += $3
  if ($2 == "expense") { spent += $3; deductible += $3 * $7 / 100 }
  if ($2 == "tax") tax += $3
} END {
  printf "income %.2f\nexpenses %.2f\ndeductible %.2f\nnet %.2f\ntax paid %.2f\n", income, spent, deductible, income - deductible, tax
}' 2026.csv
```

## Estimated tax periods

| Income received | Payment due |
| --- | --- |
| January 1 to March 31 | April 15 |
| April 1 to May 31 | June 15 |
| June 1 to August 31 | September 15 |
| September 1 to December 31 | January 15 of the next year |

A due date on a weekend or legal holiday moves to the next business day.

## Rules

- Write only what the user said or a document shows. Mark anything uncertain in the note.
- Keep every year's folder. Do not delete old ledgers or receipts.
- These files hold personal financial data. Never copy them into a project repository or send them to an outside service.
- Follow the user's writing rules: American English, no em or en dashes, plain words.
