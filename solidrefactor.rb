

class Order
  attr_reader :items
  
  def initialize(items)
    @items = items
  end
end

class Item
  attr_accessor :name, :price
  
  def initialize(name, price)
    @name = name
    @price = price
  end
end

# Responsabilidad: Calcular el total de la orden
class OrderCalculator
  def initialize(pricing_strategy = StandardPricing.new)
    @pricing_strategy = pricing_strategy
  end
  
  def calculate_total(order)
    @pricing_strategy.calculate(order.items)
  end
end

# Responsabilidad: Imprimir la orden
class OrderPrinter
  def print(order)
    order.items.each do |item|
      puts "Item: #{item.name} - Price: #{item.price}"
    end
  end
end



# Estrategia base de pricing
class PricingStrategy
  def calculate(items)
    raise NotImplementedError, "Subclasses must implement calculate method"
  end
end

# Estrategia estándar (sin descuentos)
class StandardPricing < PricingStrategy
  def calculate(items)
    items.sum(&:price)
  end
end

# Estrategia con descuento porcentual
class PercentageDiscountPricing < PricingStrategy
  def initialize(discount_percentage)
    @discount_percentage = discount_percentage
  end
  
  def calculate(items)
    subtotal = items.sum(&:price)
    subtotal * (1 - @discount_percentage / 100.0)
  end
end

# Estrategia con descuento fijo
class FixedDiscountPricing < PricingStrategy
  def initialize(discount_amount)
    @discount_amount = discount_amount
  end
  
  def calculate(items)
    subtotal = items.sum(&:price)
    [subtotal - @discount_amount, 0].max
  end
end

# Estrategia "Compra 2 lleva 3"
class BuyTwoGetOnePricing < PricingStrategy
  def calculate(items)
    sorted_items = items.sort_by(&:price)
    total = sorted_items.sum(&:price)
    
    # Por cada 3 items, descuenta el más barato
    free_items = items.size / 3
    discount = sorted_items.take(free_items).sum(&:price)
    
    total - discount
  end
end


# Interfaz/Abstracción para notificaciones
class NotificationService
  def send(recipient, message)
    raise NotImplementedError, "Subclasses must implement send method"
  end
end

# Implementación concreta: Email
class EmailNotificationService < NotificationService
  def send(recipient, message)
    puts "Email enviado a #{recipient}"
    puts "Mensaje: #{message}"
  end
end

# Implementación concreta: SMS
class SMSNotificationService < NotificationService
  def send(recipient, message)
    puts "SMS enviado a #{recipient}"
    puts "Mensaje: #{message}"
  end
end

# Implementación concreta: Push notification
class PushNotificationService < NotificationService
  def send(recipient, message)
    puts "Push notification enviada a #{recipient}"
    puts "Mensaje: #{message}"
  end
end

# Servicio que maneja el envío de confirmaciones
# Depende de la abstracción NotificationService, no de implementaciones específicas
class OrderConfirmationService
  def initialize(notification_service)
    @notification_service = notification_service
  end
  
  def send_confirmation(customer_email, order)
    message = "Tu orden ha sido confirmada. Total: #{OrderCalculator.new.calculate_total(order)}"
    @notification_service.send(customer_email, message)
  end
end

