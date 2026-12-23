package lesson;
public final class ShippingFee {
    public static int calculate(int total) {
        return total >= 50_000 ? 0 : 3000;
    }
}
