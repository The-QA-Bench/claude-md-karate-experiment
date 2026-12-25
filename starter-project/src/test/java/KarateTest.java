import io.karatelabs.junit6.Karate;
import org.junit.jupiter.api.DynamicNode;

class KarateTest {

    // Runs every .feature file under src/test/java
    @Karate.Test
    Iterable<DynamicNode> testAll() {
        return Karate.run("classpath:");
    }

}
