Scenario: Navigate to the website homepage
When I navidate to the website homepage
When I ${baselineAction} baseline with name `home-page` ignoring:
|ACCEPTABLE_DIFF_PERCENTAGE|
|5                         |

Scenario: Log in as a User
When I login as user `${swagBrokenUserName}` with password `${swagPassword}`
When I wait until element located by `id(shopping_cart_container)` appears
Then the page with the URL containing '/inventory.html' is loaded
When I ${baselineAction} baseline with name `inventory-page` ignoring:
|ELEMENT		                                |
|By.xpath(//*[@class='inventory_item_img']//img)|
