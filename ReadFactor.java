"la clase es muy grande y tiene muchas cosas que se pondria dividir en otras clases para evitar el gran tamaño"
public class User {
    private String name;
    private String address;
    private String phone;
    private String email;
    private int loyaltyPoints;
    private double accountBalance;
    private List<String> orders;
    private List<String> coupons;


    "Este metodo contiene demasiados parametros tambien tiene poca flexibilidad si lo que quiero es editar solo el correo por ejemplo"
    // Method to update user information
    public void updateInfo(String name, String address, String phone, String email) {
        this.name = name;
        this.address = address;
        this.phone = phone;
        this.email = email;
    }
    ------------Correcion------------------
    public void updateInfo(ContactInfo contactInfo) {
    this.contactInfo = contactInfo;
    }
    



    
     "Aqui hay un problema de logica ya que por la estructura del if aunque tenga 200 siempre va entrar en la primera condicion 
      ya que la cumple , esto pasa por el orden en  que estan las condiciones "
    // Method to calculate discount based on loyalty points
    public double calculateDiscount(int loyaltyPoints, double accountBalance) {
        double discount = 0.0;
        if (loyaltyPoints > 100) {
            discount = accountBalance * 0.1;
        } else if (loyaltyPoints > 200) {
            discount = accountBalance * 0.2;
        } else {
            discount = accountBalance * 0.05;
        }
        return discount;
    }

    -----------Correcion----------------
     //Aqui modificamos el orden para que primero se evaluen los 200 puntos y posterior de eso los 100 y asi tendria un flujo correcto 
        public double calculateDiscount(int loyaltyPoints, double accountBalance) {
        double discount = 0.0;
        if (loyaltyPoints > 200) {
            discount = accountBalance * 0.2;
        } else if (loyaltyPoints > 100) {
            discount = accountBalance * 0.1;
        } else {
            discount = accountBalance * 0.05;
        }
        return discount;
    }

     " Como se puede ver los metodos printOrders() y applyCoupons() siguen exactamente la misma logica y es codigo duplicado "

    // Method to print all orders
    public void printOrders() {
        for (String order : orders) {
            System.out.println("Order: " + order);
        }
    }
   
     "Este metodo realmente no aplica cupons por lo que el nombre no  esta bien asignado"
    // Method to apply coupons
    public void applyCoupons(List<String> coupons) {
        for (String coupon : coupons) {
            System.out.println("Applying coupon: " + coupon);
        }
    }
    ------------Correcion--------------------
       public void printCoupons(List<String> coupons) {
        for (String coupon : coupons) {
            System.out.println("Applying coupon: " + coupon);
        }
    }
    
    "Codigo que no se usa pero sigue estando en el archivo , debe ser eliminado "
    // Deprecated method
    public void deprecatedMethod() {
        // This method is no longer used
    }
}
