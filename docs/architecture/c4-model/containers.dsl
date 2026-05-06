// C4 Level 2 — Container diagram only (one view + styles).

workspace "Online-store-Containers" "SPA, API, database, and payment gateway" {

    model {
        customer = person "Customer" "Shops using a web browser"

        paymentGateway = softwareSystem "Payment gateway" "External card processing (for example Stripe)" "External"

        onlineStore = softwareSystem "Online store" "E-commerce SPA plus checkout API and database" {
            spa = container "Single-page app" "Product catalog and checkout UI" "React"
            api = container "Checkout API" "Cart, orders, and payment orchestration" "Node.js"
            db  = container "Database" "Orders and payment audit trail" "PostgreSQL" "Database"
        }

        customer -> spa "Uses" "HTTPS"
        onlineStore -> paymentGateway "Processes card payments via" "HTTPS"

        spa -> api "Calls JSON API" "HTTPS/REST"
        api -> db  "Reads and writes" "SQL/TCP"
        api -> paymentGateway "Submits card charges" "HTTPS"
    }

    views {
        container onlineStore "Containers" {
            include *
            autoLayout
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
