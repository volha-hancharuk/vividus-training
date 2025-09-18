Scenario: Navigate to the website homepage
When I navidate to the website homepage

Scenario: Log in as a User
When I login as user `${swagGoodUserName}` with password `${swagPassword}`

Then the page with the URL containing '/inventory.html' is loaded

Scenario: Add item to the shopping cart
When I change context to element located by `id(<itemPageId>)`
Then text `<itemName>` exists
When I click on element located by `xpath(//*[@data-test='<addToCartButtonId>'])`
When I reset context
Examples:
|itemName                         |itemPageId       |addToCartButtonId                            |
|Sauce Labs Backpack              |item_4_title_link|add-to-cart-sauce-labs-backpack              |
|Sauce Labs Bike Light            |item_0_title_link|add-to-cart-sauce-labs-bike-light            |
|Sauce Labs Bolt T-Shirt          |item_1_title_link|add-to-cart-sauce-labs-bolt-t-shirt          |
|Sauce Labs Fleece Jacket         |item_5_title_link|add-to-cart-sauce-labs-fleece-jacket         |
|Sauce Labs Onesie                |item_2_title_link|add-to-cart-sauce-labs-onesie                |
|Test.allTheThings() T-Shirt (Red)|item_3_title_link|add-to-cart-test.allthethings()-t-shirt-(red)|

Scenario: Populate checkout data
When I click on element located by `xpath(//*[@data-test='shopping-cart-link'])`
When I click on element located by `id(checkout)`
Then the page with the URL containing '/checkout-step-one.html' is loaded
When I enter `#{generate(Name.firstName)}` in field located by `xpath(//*[@data-test='firstName'])`
When I enter `#{generate(regexify '[A-Za-z]{10}')}` in field located by `xpath(//*[@data-test='lastName'])`
When I enter `#{generate(regexify '[A-Z]{3}-\d{5}')}` in field located by `xpath(//*[@data-test='postalCode'])`
When I ${baselineAction} baseline with name `checkout-step-one` ignoring:
|ACCEPTABLE_DIFF_PERCENTAGE|
|5                         |

Scenario: Complete checkout process
When I click on element located by `id(continue)`
When I click on element located by `id(finish)`
When I save text of element located by `xpath(//*[@data-test='complete-header'])` to scenario variable `actualText`
Given I initialize scenario variable `expectedText` with value `#{loadResource(/data/message.txt)}`
Then `#{eval(`${actualText}` == `${expectedText}`)}` is EQUAL_TO `true`
