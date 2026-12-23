package lesson;
import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;

public final class LabServer {
    public static void main(String[] args) throws IOException {
        var server = HttpServer.create(new InetSocketAddress(Integer.getInteger("port", 8080)), 0);
        var revision = System.getenv().getOrDefault("APP_REVISION", "local");
        server.createContext("/health", request -> respond(request, 200, "UP " + revision));
        server.createContext("/fee", request -> {
            try {
                var query = request.getRequestURI().getQuery();
                if (query == null || !query.startsWith("total=")) throw new IllegalArgumentException();
                var fee = ShippingFee.calculate(Integer.parseInt(query.substring(6)));
                respond(request, 200, Integer.toString(fee));
            } catch (IllegalArgumentException invalid) {
                respond(request, 400, "Use /fee?total=40000");
            }
        });
        server.start();
    }

    private static void respond(HttpExchange request, int status, String response) throws IOException {
        var bytes = (response + "\n").getBytes(StandardCharsets.UTF_8);
        request.sendResponseHeaders(status, bytes.length);
        try (var body = request.getResponseBody()) {
            body.write(bytes);
        }
    }
}
