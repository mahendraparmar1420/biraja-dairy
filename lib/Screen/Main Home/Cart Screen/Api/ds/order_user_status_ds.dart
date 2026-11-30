




import 'package:dio/dio.dart';

import '../../../../../Constraint/rest_constraint.dart';
import '../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../base/rest_client.dart';
import '../../../../../main.dart';
import '../entity/order_user_status_request.dart';
import '../entity/order_user_status_response.dart';

class OrderUserStatusDS {
  Stream<OrderUserStatusResponse> orderUserStatusDS({required OrderUserStatusRequest orderUserStatusRequest}) {
    FormData formData = FormData.fromMap(orderUserStatusRequest.toJson());
    return RestClient()
        .dio()
        .post(RestConstants.orderUserUpdate,
        data: formData,
        options: Options(headers: {
          "Content-Type": "multipart/formdata",
          // "X-Authorization":
          // RestConstants.appKey,
          "Authorization" :
          // "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIzIiwianRpIjoiNjg4OWUwZjIzYzZkNzBmOGE3ZWI5YWY4OTQ3OTU1Njc1YWFhYWUwMmRiMzE3Njc0MzFkMDA2ODE3MzQ1MDg1ZjY2MzZkZGYxYTkzODc3YzciLCJpYXQiOjE2OTQ3NjA0NzcuODU2MDg1LCJuYmYiOjE2OTQ3NjA0NzcuODU2MDg3LCJleHAiOjE3MjYzODI4NzcuODQ4ODU0LCJzdWIiOiI0NSIsInNjb3BlcyI6W119.X7YyEniyzk5-KNAJAWKB7ah7EoANplq5SBPzAt_fhfea3ViughK5-CA75LONYtARJFIdsUKxOYhxkJ7kZfU5E5V5dFDr8HGSLO1BJmYHyZOiRD33zflCS54YzTVSoBa3ZQ4T8kvyC71Bgd4uK345mZA8imnazkOacyTabjMcteW1wroIlU_QzgSfQwpJxSQq4g1wM0Hit6vea_R_5dTwznouK4r2nl_qZwxMEusStnpsUd77hlorNj55ZN28IXv_G32EIy4lbyHdcjuzM4i6F5BRyou7Fgx-GwDToOY2siqY0OSxqlf2R3miP6zASfwPTBhauCpK8PsFoAuWKnEInkqE9qDAi9JUSep2B2pNuHgTkVWqj3JtZJXFuMZTrOTCS_c9eoJ_8yN2v0WGaa66ygglbMVQQrcYG32_KG-ZJ2VFoCNrkmNiyyTzkU9kBsdhRfg92Q3a44TmCmMCeA3PrNEOD1zSbWWkASu7Ee_mPgtqBHTYN7HT0srEpblojCp9KjoXnxofl770mzffdkHfXhGIGTZej7wh2ekXYfHo-5x-Ic7R7vDbcG5lgTf1uWyi7vZXKTV3BwufXyrpAMUsYARKCckEqryIB_lj49ivJL65x3aTWcsOQRzrREuKtD8v2ktPGbbvOrDkC_JSlJ-uOlVpXVX3Kgv_h-aViJys0Ng"
          "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}"
          ,
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return OrderUserStatusResponse.fromJson(response.data);
      },
    );
  }
}
