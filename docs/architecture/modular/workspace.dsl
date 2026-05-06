// Small demo: `!const` + one workspace + one diagram (+ styles).
// Full C4 progression lives under architecture/c4-model/ (one main view per file).

!const SYSTEM_NAME "Online store (modular)"
!const SYSTEM_DESCRIPTION "Minimal workspace showing !const only"

workspace "${SYSTEM_NAME}" "${SYSTEM_DESCRIPTION}" {

    model {
        customer = person "Customer" "Shops using a web browser"

        paymentGateway = softwareSystem "Payment gateway" "External card processing (for example Stripe)" "External"

        onlineStore = softwareSystem "Online store" "E-commerce SPA plus checkout API and database"

        customer    -> onlineStore    "Shops and checks out" "HTTPS"
        onlineStore -> paymentGateway "Processes card payments via" "HTTPS"
    }

    views {
        systemContext onlineStore "Context" {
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
            element "External" {
                background #999999
                color #ffffff
            }
            relationship "Relationship" {
                dashed false
            }
        }
    }

}
