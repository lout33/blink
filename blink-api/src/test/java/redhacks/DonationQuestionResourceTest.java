package redhacks;

import io.quarkus.test.junit.QuarkusTest;
import io.restassured.http.ContentType;
import org.junit.jupiter.api.Test;

import static io.restassured.RestAssured.given;
import static org.hamcrest.CoreMatchers.is;
import static org.hamcrest.CoreMatchers.notNullValue;

@QuarkusTest
public class DonationQuestionResourceTest {

    @Test
    public void testGetQuestions() {
        given()
            .when().get("/api/questions")
            .then()
            .statusCode(200)
            .contentType(ContentType.JSON)
            .body("size()", is(8));
    }

    @Test
    public void testQuestionsHaveRequiredFields() {
        given()
            .when().get("/api/questions")
            .then()
            .statusCode(200)
            .body("[0].question", notNullValue());
    }
}
