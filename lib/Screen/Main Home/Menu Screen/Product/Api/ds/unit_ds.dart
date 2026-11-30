import 'package:dio/dio.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/show_Product_response.dart';
import '../entity/unit_response.dart';

class UnitDS {
  Stream<UnitResponse> unitDs(int unitId) {
    return RestClient()
        .dio()
        .get(
      "${RestConstants.unitProduct}product_category_id=$unitId",
      options: Options(headers: {
        "Content-Type": "Application/json",
       // "Authorization" : "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiZDIwMGE2YmNmODRiY2ZlNWVjMGE5YjZlZTIwN2VjMWVkYzhlNDAyZmVmZTNiOGU1YjFiZmYxYmMzMTljMDE2ODhkZTY5YzkyZmMyYWYzYjUiLCJpYXQiOjE2ODkwNTQ1NDkuNjE3MTg2LCJuYmYiOjE2ODkwNTQ1NDkuNjE3MTg5LCJleHAiOjE3MjA2NzY5NDkuNjA0NDE0LCJzdWIiOiIxOCIsInNjb3BlcyI6W119.Pzxh7Ltcnltb9C6IDEL6NA0FG7ETMCf93UeE4bmM9y39o3dFR7e3Y-Yy-d9klG_TzJReVPH9qO2qxSnMjptRW3HTUEPNzmIJupnNiQa7NP7ONY50l4dVQyxLydlhIQKIx2d9YNVeAyVYpBExaJQO9nJymgVUaCcyBGpaBNg369R6mZFW9u0kwrk_ocOkMZTLeLR_YY7XiawNgpDqIeUCsqMnVYhoTVwmyXizjYS2EjwHxZUhqnwMKR8Fm9DouevVh05pGbehHCZYhFpns4ASZBR57bRFS0kvM3EOnHx5aseTSD1AGrHmhA7Cn8JBLBf9p3o0zARWyjWLJxcCk_Ua2ihVE2q-tFc8D7Lueem7lufzux3kWOBLGOYlYz9A2LoRMt8V0DJkBZ642xwvh7tloW7VcZgUWN-7ud2SuavryEX-SAyegCEDvWhjADCpOSIaIozaoF2M14qq0EbMbCAqHNQtnrHCUgd8WfT7iNdFYqN2EaTstiKYOdaWwHNFKJFUek2be_1qEIWPn0W3iN-5XERTtViFH1BLwuKqGiKKqmko2QOVcdvzJTHMKCExeepW8to3v7R4QFcnLYfx-W_BlrT-KEmxV_jZhVlM9_ZgepFXKMeYJhySzNJqsoN72HtrTqVMAasGu7ys97o4R_bkO0sYHyDAr8NYsh7UA02JVY4",
        "Authorization" : "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiZWU2NzIyMTE3YWVhZGU1MWQwMmQ2MDFiODM4ZWZiNTFlOWFjYWU0MzlkNDcyODBiYjdmYjY0M2Q1ZmEwNmE3N2ZlYjU4NjU5NGNmMWIwMjYiLCJpYXQiOjE2ODc4NjQyMzMuMDA3MTg2LCJuYmYiOjE2ODc4NjQyMzMuMDA3MTkxLCJleHAiOjE3MTk0ODY2MzIuNjc5MTkyLCJzdWIiOiIxMyIsInNjb3BlcyI6W119.mYD47IR5JwPp9t85lNzJgmIYIwD5UOH1GAwu9qmq-uvhHCdvEwSef39J6ZKjCWmuuuHY9ToOF4C-3mC5mvvVu4rGlXkiagDDzgR3dGgQPicTg1BXL4wth6TGqsKVYySWxOXOY0Rm8af2--n2xm1HJPEk44F5dypmOJivTnlOHA6l_aA3uuETMq60hcOUwA7nOUlWrJs8Uwks4nIS6KpyOqRpud8Zxb_HLcUkr5xdDTOYAzR1HWRx5oTEjGakTWFWf3RZ9csZU3hLvlM2TRbjrInyMDrZCirCCzAb3UvfnYOUEjZ-67wwF0KXQYGB2RxzZDwH2pIfQfpV5bH8PwvrxCvvqi9uJgDnSuflJdq5JIFicXk7QD9-BdXnwResYAlXjERPNJpu0xh4kNOuL-rN_sf5sTJ3HFJmzCnTb_Ucyqry4aA1Rwfl_PAjCanc4aBsM1ikmU513KLo0aAxbobo9UBz_76Im1B_aYe0c6Hc5Iy38Lsr9G134na15KW02JWwPikA7kaPjPxgbYAy0nPkiBH7DlMNRcx6TqRO7Hb0zvdFXPSSOBdZCNbUbzu7AggpQ05LnrzHDYihr-F8imKB17JOaF4HkN-9Phex2rx6ZTYAYxhIfOV08cyHReMrjA7OvhBQMudF0zz5cRuXCzHiknp-y-romhvKGEGtu4IQoXE ",
            // "${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return UnitResponse.fromJson(response.data);
      },
    );
  }
}
