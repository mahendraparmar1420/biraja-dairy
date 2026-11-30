import 'package:dio/dio.dart';
import '../../../../../../Constraint/get_users_data.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/update_product_request.dart';
import '../entity/update_product_response.dart';

class UpdateProductDS {
  Stream<UpdateProductResponse> updateProductDs({required UpdateProductRequest updateProductRequest}) {
    FormData formData = FormData.fromMap(updateProductRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.updateProduct,
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
       // "Authorization": "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiZTQyZjYxNDMzZjc0OGQ2ZjViMTU1NzhmZTkwZWM4ZGIxMjczZmJhMTFlNWM3NDcwMjEzZjgwOWFiNDdjYmQ1YjQyMGI4MTI3YjExZmU0MTUiLCJpYXQiOjE2ODg0NTE5MzMuMjI5NjM4LCJuYmYiOjE2ODg0NTE5MzMuMjI5NjQxLCJleHAiOjE3MjAwNzQzMzMuMjI0OTYzLCJzdWIiOiIxNiIsInNjb3BlcyI6W119.kfyyhRM5y03tVQxv31Dd5Ht8cf_7h4R-I33P0ceLIBCKJxnmTqVPeOH4dT9wcv2nu7KvZQXfn1ak0S10q801fcsEUxthjGMFp8u_E0DgvU9Wsi5lijlU6ZCn_kiagHxyaSZc2pHk8Tq5X0ND0v4hW0R4TBFvLDangsDQ7io8Osiqcv_BfvE-RwKIKizAuypfaHaykTVkh-H_Y_t7SoFmK9nnCy65O9XKhoOuXlr6ZtLaW2LblKPwVqYLIcUd0C6PNfNrwhCpAdZPNhGwGRc5xolz63Ui6XEDmp5KKA1rHF-jHD1NSLMzh6T9C0PyW4V8pk4QT_ekyguXMnnnLwzRuUCPqY8PxkTEKTAOOanblRpUU_W9CZc-xMvSqyRtbHDomyrecj13Am3a_CsXM3KWuwdJqX7fVEdZQMJL7pXpTwQI99RyhQ2QvD6_TeV6TaCbnvawY3nrXX_9p4uFhFOy_vG6E669_DX8UeLXnOuCS1IAlbOhR4JEarENEDcsUkC7MWpTPJejiMCVuvJdz7zflbXZi-ds2jsv9AIHD8b0_NidN5lx4EM_PGT3Ct87Win5GwbqGHkCD-a3v7iR1BbnmYMVW6OXD-bsw2-xvEJwfBP6rsOcICAOWkDVAtzm88yO4ViASGTO0H20rACLgJG3nu6daiwktwc4_rdUL4tUKj4",
         "Authorization":
         "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}"
      }),
    )
        .asStream()
        .map(
          (response) {
        return UpdateProductResponse.fromJson(response.data);
      },
    );
  }
}
