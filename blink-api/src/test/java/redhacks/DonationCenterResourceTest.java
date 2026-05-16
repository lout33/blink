package redhacks;

import io.quarkus.test.junit.QuarkusTest;
import io.restassured.http.ContentType;
import org.junit.jupiter.api.Test;

import static io.restassured.RestAssured.given;
import static org.hamcrest.CoreMatchers.hasItems;
import static org.hamcrest.CoreMatchers.is;
import static org.hamcrest.CoreMatchers.notNullValue;

@QuarkusTest
public class DonationCenterResourceTest {

    @Test
    public void testGetNearestDonationCenter() {
        given()
            .when().get("/api/centers/nearest?longitude=-46.64&latitude=-23.55")
            .then()
            .statusCode(200)
            .contentType(ContentType.JSON);
    }

    @Test
    public void testNearestCenterHasRequiredFields() {
        given()
            .when().get("/api/centers/nearest?longitude=-46.64&latitude=-23.55")
            .then()
            .statusCode(200)
            .body("[0].name", notNullValue());
    }
}
