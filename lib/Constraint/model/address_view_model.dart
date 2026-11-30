

import 'package:milk_basket/Constraint/list_constraint.dart';

class AddressViewModel{
  String? name;
  String? houseflatno;
  String? localityarea;
  String? address;
  String? postcode;
  String? cityname;

  AddressViewModel(
      {
        required this.name,
        required this.houseflatno,
        required this.localityarea,
        required this.postcode,
        this.address,
        this.cityname
      });

  AddressViewModel.formJson(Map<String, dynamic> json){
    name = json['name'];
    houseflatno = json['houseflatno'];
    localityarea = json['localityarea'];
    address = json['address'];
    postcode = json['postcode'];
    cityname = json['cityname'];
  }

  Map<String, dynamic> toJson(){
    final Map<String,dynamic> data = <String,dynamic>{};
    data['productTitle'] = name;
    data['productPrice'] = houseflatno;
    data['productQty'] = localityarea;
    data['productDisc'] = address;
    data['productUnit'] = postcode;
    data['cityname'] = cityname;
    return data;
  }
}