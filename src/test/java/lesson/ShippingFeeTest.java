package lesson;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

class ShippingFeeTest {
    @Test void chargesOrdersBelowThreshold() {
        assertEquals(3000, ShippingFee.calculate(49_999));
    }

    @Test void waivesFeeAtThreshold() {
        assertEquals(0, ShippingFee.calculate(50_000));
    }
}
