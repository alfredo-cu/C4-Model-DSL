# arch.dsl
workspace {
  model {
    user = person "User" "A customer of our system" "My customer"
    sw = softwareSystem "Software System" "My complex project"

    user -> sw "uses"
  }

  views {
    systemContext sw "SystemContext" {
      include *
      autolayout lr
    }
  }
}