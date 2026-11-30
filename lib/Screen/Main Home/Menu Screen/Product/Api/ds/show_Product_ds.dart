import 'package:dio/dio.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/show_Product_response.dart';

class ShowProductDS {
  Stream<ShowProductResponse> showProductDs() {
    return RestClient()
        .dio()
        .get(
      RestConstants.getShowProduct,
      options: Options(headers: {
        "Content-Type": "Application/json",
       // "Authorization" : "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiZDIwMGE2YmNmODRiY2ZlNWVjMGE5YjZlZTIwN2VjMWVkYzhlNDAyZmVmZTNiOGU1YjFiZmYxYmMzMTljMDE2ODhkZTY5YzkyZmMyYWYzYjUiLCJpYXQiOjE2ODkwNTQ1NDkuNjE3MTg2LCJuYmYiOjE2ODkwNTQ1NDkuNjE3MTg5LCJleHAiOjE3MjA2NzY5NDkuNjA0NDE0LCJzdWIiOiIxOCIsInNjb3BlcyI6W119.Pzxh7Ltcnltb9C6IDEL6NA0FG7ETMCf93UeE4bmM9y39o3dFR7e3Y-Yy-d9klG_TzJReVPH9qO2qxSnMjptRW3HTUEPNzmIJupnNiQa7NP7ONY50l4dVQyxLydlhIQKIx2d9YNVeAyVYpBExaJQO9nJymgVUaCcyBGpaBNg369R6mZFW9u0kwrk_ocOkMZTLeLR_YY7XiawNgpDqIeUCsqMnVYhoTVwmyXizjYS2EjwHxZUhqnwMKR8Fm9DouevVh05pGbehHCZYhFpns4ASZBR57bRFS0kvM3EOnHx5aseTSD1AGrHmhA7Cn8JBLBf9p3o0zARWyjWLJxcCk_Ua2ihVE2q-tFc8D7Lueem7lufzux3kWOBLGOYlYz9A2LoRMt8V0DJkBZ642xwvh7tloW7VcZgUWN-7ud2SuavryEX-SAyegCEDvWhjADCpOSIaIozaoF2M14qq0EbMbCAqHNQtnrHCUgd8WfT7iNdFYqN2EaTstiKYOdaWwHNFKJFUek2be_1qEIWPn0W3iN-5XERTtViFH1BLwuKqGiKKqmko2QOVcdvzJTHMKCExeepW8to3v7R4QFcnLYfx-W_BlrT-KEmxV_jZhVlM9_ZgepFXKMeYJhySzNJqsoN72HtrTqVMAasGu7ys97o4R_bkO0sYHyDAr8NYsh7UA02JVY4",
        "Authorization" : "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return ShowProductResponse.fromJson(response.data);
      },
    );
  }
}
