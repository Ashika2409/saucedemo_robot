# SauceDemo Test Automation (Robot Framework)

UI test automation for [saucedemo.com](https://www.saucedemo.com) using
Robot Framework, SeleniumLibrary and Python.

## What is covered
- Login: valid login (smoke)
- Login errors, data-driven with Test Template: locked-out user,
  wrong password, empty username, empty password
- End-to-end checkout: login, add item to cart, cart badge, checkout details,
  order confirmation, logout

Manual test cases are in `Saucedemo_Manual_Test_Cases.pdf`.

## Project structure
```
saucedemo_robot/
├── resources/
│   ├── common.resource            # browser setup/teardown, login keyword
│   └── pages/                     # one resource file per page
│       ├── inventory_page.resource
│       ├── cart_page.resource
│       ├── checkout_page.resource
│       └── login_page.resource
├── tests/
│   ├── login.robot
│   ├── login_template.robot       # data-driven login errors
│   └── e2e_checkout.robot
├── variables/
│   └── qa.py                      # URL, users, test data
└── requirements.txt
```

## Design choices
- Page-based resource files keep locators and keywords in one place per page.
- Test data lives in `variables/qa.py`, not inside tests.
- Test Template for data-driven cases: a new scenario is one new row.
- Explicit waits (`Wait Until Element Is Visible`), no fixed sleeps.
- Locators use `data-test` attributes or ids where available.
- Tags: `Smoke`, `Negative`, `e2e`.

## Setup
Requires Python 3.9+ and Google Chrome.

```
pip install -r requirements.txt
```

## Run the tests
All tests:
```
robot -d results tests/
```
Only smoke tests:
```
robot -d results --include Smoke tests/
```
Only the e2e flow:
```
robot -d results --include e2e tests/
```
Reports are written to `results/` (`log.html`, `report.html`, `output.xml`).

## Possible next steps
- CI with GitHub Actions (smoke on every pull request, headless Chrome)
- More page coverage (sorting, product detail, cart removal)