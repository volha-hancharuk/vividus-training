Scenario: Navigate to the website homepage
When I navidate to the website homepage

Scenario: Log In
When I login as user `${swagGoodUserName}` with password `${swagPassword}`
When I wait until element located by `id(shopping_cart_container)` appears
Then the page with the URL containing '/inventory.html' is loaded

Scenario: Add items to the shopping cart
When I click on element located by `xpath(//*[@data-test='product-sort-container'])`
When I scroll element located by `xpath(//select[@class='product_sort_container']/option[contains(., '<sortingValue>')])` into view
When I click on element located by `xpath(//select[@class='product_sort_container']/option[contains(., '<sortingValue>')])`
When I reset context
When I save text of element located by `xpath((//*[@data-test='inventory-item-price'])[1])` to scenario variable `price`
Given I initialize story variable `price<cartBadgeCount>` with value `#{replaceFirstByRegExp((.*\$)(\d\d?.\d{2}), $2, ${price})}`
When I click on element located by `xpath((//*[@class='pricebar']//button)[1])`
When I save text of element located by `xpath(//*[@data-test='shopping-cart-badge'])` to story variable `cartCount`
Then `${cartCount}` is EQUAL_TO `<cartBadgeCount>`
Examples:
|cartBadgeCount|sortingValue       |
|1             |Price (low to high)|
|2             |Price (high to low)|

Scenario: Populate checkout data
When I click on element located by `xpath(//*[@data-test='shopping-cart-link'])`
When I wait until element located by `xpath(//*[@data-test='inventory-item'])` appears
Then number of elements found by `xpath(//*[@data-test='inventory-item'])` is equal to `${cartCount}`
When I click on element located by `id(checkout)`
Then the page with the URL containing '/checkout-step-one.html' is loaded
When I enter `#{generate(Name.firstName)}` in field located by `xpath(//*[@data-test='firstName'])`
When I enter `#{generate(regexify '[A-Za-z]{10}')}` in field located by `xpath(//*[@data-test='lastName'])`
When I enter `#{generate(regexify '[A-Z]{3}-\d{5}')}` in field located by `xpath(//*[@data-test='postalCode'])`
When I ${baselineAction} baseline with name `checkout-step-one` ignoring:
|ACCEPTABLE_DIFF_PERCENTAGE|
|5                         |

Scenario: Validate order summary and complete order
When I click on element located by `id(continue)`
When I wait until element located by `xpath(//*[@data-test='inventory-item'])` appears
Then the page with the URL containing '/checkout-step-two.html' is loaded
When I ${baselineAction} baseline with name `checkout-step-two`
When I save text of element located by `xpath(//*[@data-test='subtotal-label'])` to scenario variable `totalPrice`
Given I initialize scenario variable `totalPrice` with value `#{replaceFirstByRegExp((.*\$)(\d\d?.\d{2}.*), $2, ${totalPrice})}`
Then `#{round(#{eval(${price1} + ${price2})}, 2)}` is EQUAL_TO `#{round(${totalPrice}, 2)}`
When I click on element located by `id(finish)`
When I save text of element located by `xpath(//*[@data-test='complete-header'])` to scenario variable `actualText`
Then `#{eval(`${actualText}` == `Thank you for the order!`)}` is EQUAL_TO `true`
