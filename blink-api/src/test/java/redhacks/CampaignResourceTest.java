package redhacks;

import io.quarkus.test.junit.QuarkusTest;
import io.restassured.http.ContentType;
import org.junit.jupiter.api.Test;

import static io.restassured.RestAssured.given;
import static org.hamcrest.CoreMatchers.hasItems;
import static org.hamcrest.CoreMatchers.is;
import static org.hamcrest.CoreMatchers.notNullValue;

@QuarkusTest
public class CampaignResourceTest {

    @Test
    public void testGetCampaigns() {
        given()
            .when().get("/api/campaigns")
            .then()
            .statusCode(200)
            .contentType(ContentType.JSON)
            .body("size()", is(5));
    }

    @Test
    public void testGetActiveCampaigns() {
        given()
            .when().get("/api/campaigns/active")
            .then()
            .statusCode(200)
            .contentType(ContentType.JSON)
            .body("size()", notNullValue());
    }

    @Test
    public void testCampaignsHaveRequiredFields() {
        given()
            .when().get("/api/campaigns")
            .then()
            .statusCode(200)
            .body("[0].title", notNullValue())
            .body("[0].description", notNullValue())
            .body("[0].location", notNullValue())
            .body("[0].startDate", notNullValue())
            .body("[0].endDate", notNullValue());
    }
}
