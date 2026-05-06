// Dynamic (behaviour) diagram only — not C4 “code” level; one view + styles.
// Needs the same static relationships the dynamic steps reference.

workspace "Online-store-Checkout-flow" "Ordered checkout: customer through to database" {

    model {
        customer = person "Customer" "Shops using a web browser"

        paymentGateway = softwareSystem "Payment gateway" "External card processing (for example Stripe)" "External"

        onlineStore = softwareSystem "Online store" "E-commerce SPA plus checkout API and database" {
            spa = container "Single-page app" "Product catalog and checkout UI" "React"
            api = container "Checkout API" "Cart, orders, and payment orchestration" "Node.js" {
                checkoutController = component "Checkout controller" "Handles HTTP checkout endpoints" "Express"
                paymentClient        = component "Payment client" "Server-side client for the gateway API" "Node.js"
                orderRepository      = component "Order repository" "Persists orders and payment outcomes" "TypeORM"
            }
            db = container "Database" "Orders and payment audit trail" "PostgreSQL" "Database"
        }

        customer -> spa "Uses" "HTTPS"
        onlineStore -> paymentGateway "Processes card payments via" "HTTPS"

        spa -> api "Calls JSON API" "HTTPS/REST"
        api -> db  "Reads and writes" "SQL/TCP"
        api -> paymentGateway "Submits card charges" "HTTPS"

        checkoutController -> paymentClient "Requests card capture" "In-process"
        checkoutController -> orderRepository "Loads and updates orders" "In-process"
        paymentClient      -> paymentGateway "HTTPS API calls" "HTTPS"
    }

    views {
        dynamic onlineStore "Checkout-flow" {
            title "Pay with card at checkout"
            customer -> spa "Submits payment in checkout UI" "HTTPS"
            spa      -> api "POST /checkout/pay" "HTTPS/REST"
            api      -> paymentGateway "Authorize card charge" "HTTPS"
            api      -> db "Store order and payment outcome" "SQL/TCP"
            autoLayout lr
        }

        styles {
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
            }
            element "Component" {
                background #85bbf0
                color #000000
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Database" {
                shape Cylinder
            }
            relationship "Relationship" {
                dashed false
            }
        }
    }

}
