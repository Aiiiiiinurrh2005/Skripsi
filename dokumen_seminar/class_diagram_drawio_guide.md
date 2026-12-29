# CLASS DIAGRAM SISTEM CV HARI DUA PUTRA (UNTUK DRAW.IO)

Dokumen ini berisi **Class Diagram** yang sesuai 100% dengan kode kelas sebenarnya (`Model`, `Event`, `Listener`, `Service`, dan `Controller`) pada project Laravel **CV Hari Dua Putra**, siap digunakan untuk Bab III Skripsi maupun slide seminar terbuka.

Tersedia **2 format siap lempar ke draw.io**:
1. **File Native Draw.io Multi-Tab (`class_diagram_cv_hari_dua_putra.drawio`)**: Berisi **2 Tab Class Diagram lengkap** (`CD-1 Domain Models & Service` dan `CD-2 Arsitektur Controllers MVC`) dengan kotak 3 kompartemen standar UML (`Nama Class | Atribut | Metode`), angka kardinalitas (`1`, `0..*`, `1..*`), komposisi (`♦`), dan ketergantungan (`..>`) yang 100% bisa diedit bebas.
2. **Kode PlantUML (`@startuml ... @enduml`)**: Siap *copy-paste* langsung ke menu **Arrange $\rightarrow$ Insert $\rightarrow$ Advanced $\rightarrow$ PlantUML...** di draw.io.

---

## OPSI 1 (Paling Direkomendasikan & Bisa Diedit Bebas): Buka File `.drawio` 2 Halaman

1. Buka **https://app.diagrams.net/**.
2. Klik **File $\rightarrow$ Open from $\rightarrow$ Device...** lalu pilih:
   `D:\new web\dokumen_seminar\class_diagram_cv_hari_dua_putra.drawio`
3. Tersedia **2 Tab**:
   - **Tab 1 (`CD-1 Domain Models & Service`)**: 7 entitas model utama (`User`, `Category`, `Product`, `Customer`, `Order`, `OrderItem`, `OrderStatusHistory`) beserta `OrderStatusUpdated`, `SendWhatsAppNotification`, dan `WhatsAppService`.
   - **Tab 2 (`CD-2 Arsitektur Controllers MVC`)**: Seluruh *controller* publik, admin, *webhook*, dan *owner* beserta interaksinya terhadap lapisan Model dan WhatsApp Service.

---

## OPSI 2: Kode PlantUML Class Diagram (`Arrange -> Insert -> Advanced -> PlantUML...`)

### 1. Kode PlantUML: `CD-1` Class Diagram Entitas Domain Model & Service Inti

```plantuml
@startuml
top to bottom direction
skinparam shadowing false
skinparam classAttributeIconSize 0
skinparam nodesep 35
skinparam ranksep 45

class User <<Model>> #F1F5F9 {
  - id : bigint
  - name : string
  - email : string
  - role : enum('admin','owner')
  - email_verified_at : timestamp
  - password : string
  - remember_token : string
  --
  # casts() : array
}

class Category <<Model>> #EFF6FF {
  - id : bigint
  - name : string
  --
  + products() : HasMany
}

class Product <<Model>> #EFF6FF {
  - id : bigint
  - category_id : bigint
  - name : string
  - description : text
  - image : string
  - price : float
  - material_cost : float
  - design_fee : float
  - stock : int
  --
  + category() : BelongsTo
  + orderItems() : HasMany
  + getTotalCostAttribute() : float
  + getProfitPerUnitAttribute() : float
  + getProfitMarginAttribute() : float
}

class Customer <<Model>> #EFF6FF {
  - id : bigint
  - name : string
  - whatsapp : string
  - address : string
  --
  + orders() : HasMany
}

class Order <<Model>> #FEF3C7 {
  - id : bigint
  - order_number : string
  - customer_id : bigint
  - total_amount : float
  - status : string
  - payment_status : string
  - payment_method : string
  - payment_type : string
  - dp_amount : float
  - remaining_amount : float
  - payment_proof : string
  - payment_confirmed_at : datetime
  - payment_confirmed_by : string
  --
  + {static} statusList() : array
  + {static} paymentStatusList() : array
  + {static} paymentMethodList() : array
  + isPaymentConfirmed() : bool
  + needsPaymentConfirmation() : bool
  + customer() : BelongsTo
  + orderItems() : HasMany
  + statusHistories() : HasMany
}

class OrderItem <<Model>> #FEF3C7 {
  - id : bigint
  - order_id : bigint
  - product_id : bigint
  - quantity : int
  - price : decimal
  - specification : text
  - design_file : string
  --
  + order() : BelongsTo
  + product() : BelongsTo
}

class OrderStatusHistory <<Model>> #FEF3C7 {
  - id : bigint
  - order_id : bigint
  - status : string
  - note : string
  - created_at : datetime
  --
  + order() : BelongsTo
}

class OrderStatusUpdated <<Event>> #FAF5FF {
  + order : Order
  --
  + __construct(order : Order)
}

class SendWhatsAppNotification <<Listener>> #F0FDF4 {
  # whatsAppService : WhatsAppService
  --
  + __construct(ws : WhatsAppService)
  + handle(event : OrderStatusUpdated) : void
}

class WhatsAppService <<Service>> #F0FDF4 {
  # provider : string
  # token : string
  # phoneId : string
  # client : Client
  --
  + sendText(to : string, text : string) : ?array
  + getDeviceStatus() : array
  # sendViaFonnte(to : string, text : string) : ?array
  # sendViaMeta(to : string, text : string) : ?array
}

Category "1" -- "0..*" Product : memiliki >
Product "1" -- "0..*" OrderItem : dipesan dalam >
Customer "1" -- "0..*" Order : melakukan >
Order "1" *-- "1..*" OrderItem : terdiri dari >
Order "1" *-- "1..*" OrderStatusHistory : mencatat >
User "1" ..> "0..*" Order : <<verifies>>
Order ..> OrderStatusUpdated : <<dispatches>>
SendWhatsAppNotification ..> OrderStatusUpdated : <<handles>>
SendWhatsAppNotification --> WhatsAppService : <<uses>>
@enduml
```

---

### 2. Kode PlantUML: `CD-2` Class Diagram Controllers & MVC Architecture

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam classAttributeIconSize 0
skinparam nodesep 25
skinparam ranksep 55

package "Customer & Public Controllers" #EFF6FF {
  class AuthController {
    + showLoginForm()
    + login(request : Request)
    + logout(request : Request)
  }
  class CatalogController {
    + index(request : Request)
    + show(product : Product)
  }
  class CartController {
    + index()
    + add(request : Request, product : Product)
    + update(request : Request, key : string)
    + remove(key : string)
    + clear()
  }
  class CheckoutController {
    # whatsAppService : WhatsAppService
    + index()
    + store(request : Request)
    + success(orderNumber : string)
  }
  class TrackingController {
    + index(request : Request)
    + show(orderNumber : string)
    + uploadProof(request : Request, orderNumber : string, ws : WhatsAppService)
  }
  class FonnteWebhookController {
    + handle(request : Request, ws : WhatsAppService) : JsonResponse
  }
}

package "Domain Models & Services" #FEF3C7 {
  class DomainModels <<Eloquent ORM>> {
    User
    Category
    Product
    Customer
    Order
    OrderItem
    OrderStatusHistory
  }
  class WhatsAppService <<Service>> #F0FDF4 {
    + sendText(to : string, text : string)
    + getDeviceStatus()
  }
  class OrderStatusUpdated <<Event>> #FAF5FF
}

package "Admin & Owner Controllers" #FFFBEB {
  class AdminOrderController <<Admin\\OrderController>> {
    + index(request : Request)
    + show(order : Order)
    + update(request : Request, order : Order)
    + confirmPayment(request : Request, order : Order, ws : WhatsAppService)
    + destroy(order : Order)
  }
  class AdminMasterControllers {
    + CategoryController
    + ProductController
    + ProductCostController
    + CustomerController
  }
  class ReportAndDashboardControllers {
    + Admin\\DashboardController::index()
    + Admin\\ReportController::index(request)
  }
  class OwnerDashboardController #FAF5FF {
    + index(request : Request)
    + updateProductCost(request : Request, product : Product)
  }
}

AuthController ..> DomainModels
CatalogController ..> DomainModels
CartController ..> DomainModels
CheckoutController ..> DomainModels
CheckoutController ..> WhatsAppService
TrackingController ..> DomainModels
TrackingController ..> WhatsAppService
FonnteWebhookController ..> DomainModels
FonnteWebhookController ..> WhatsAppService

DomainModels <.. AdminOrderController
WhatsAppService <.. AdminOrderController
OrderStatusUpdated <.. AdminOrderController
DomainModels <.. AdminMasterControllers
DomainModels <.. ReportAndDashboardControllers
DomainModels <.. OwnerDashboardController
@enduml
```
