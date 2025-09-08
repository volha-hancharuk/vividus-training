Scenario: Navigate to the website homepage
When I navidate to the website homepage

Scenario: Log in as a User
When I login as user `${swagLockedUserName=}` with password `${swagPassword}`
Then the page with the URL containing '/inventory.html' is loaded
Then number of elements found by `xpath(//*[@class='inventory_item_img']//img)` is EQUAL_TO `6`
