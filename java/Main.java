public class Main {
    public static void main(String[] args) {
        Employee emp1 = new Employee(101, "Ananya Sharma", "Engineering", 55000.00);
        Employee emp2 = new Employee(102, "Rohan Verma", "Product", 48000.00);
        Employee emp3 = new Employee(103, "Meera Nair", "HR", 42000.00);

        emp1.displayDetails();
        emp2.displayDetails();
        emp3.displayDetails();
    }
}