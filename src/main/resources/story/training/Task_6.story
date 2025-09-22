Lifecycle:
Examples:
|username        |
|swagGoodUserName|
|swagSlowUserName|

Scenario: Navigate to the website homepage
When I navidate to the website homepage

Scenario: Log in as a User
When I login as user `${<username>}` with password `${swagPassword}`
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

Scenario: Validate the number of items in the shopping cart
When I click on element located by `xpath(//*[@data-test='shopping-cart-link'])`
Then number of elements found by `xpath(//*[@data-test='inventory-item'])` is EQUAL_TO `6`

Scenario: Remove items from shopping cart
When I click on element located by `id(<button>)`
Examples:
|button                                  |
|remove-sauce-labs-backpack              |
|remove-sauce-labs-bike-light            |
|remove-sauce-labs-bolt-t-shirt          |
|remove-sauce-labs-fleece-jacket         |
|remove-sauce-labs-onesie                |
|remove-test.allthethings()-t-shirt-(red)|

Scenario: Log Out
When I click on element located by `id(react-burger-menu-btn)`
When I click on element located by `id(logout_sidebar_link)`
When I wait until element located by `id(user-name)` appears
