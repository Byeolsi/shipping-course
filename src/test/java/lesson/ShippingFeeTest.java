package lesson;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

class ShippingFeeTest {
    @Test void chargesOrdersBelowThreshold() {
        assertEquals(2500, ShippingFee.calculate(1));
    }

    @Test void waivesFeeAtThreshold() {
        assertEquals(0, ShippingFee.calculate(50_000));
    }
}
