import 'package:flutter/cupertino.dart';

class AddressProvider with ChangeNotifier{
  // var datalist=<Users>[];
  List<Users> dataList=[];
  var formKey=GlobalKey<FormState>();
  var nameController=TextEditingController();
  var phoneController=TextEditingController();
  var streetController=TextEditingController();
  var villageController=TextEditingController();
  var pincodeController=TextEditingController();
  var districtController=TextEditingController();
  var stateController=TextEditingController();

  void addAddress(BuildContext context){
    if(formKey.currentState!.validate()){
      if(nameController.text.isNotEmpty&&phoneController.text.isNotEmpty&&streetController.text.isNotEmpty&& villageController.text.isNotEmpty&& pincodeController.text.isNotEmpty&& districtController.text.isNotEmpty&& stateController.text.isNotEmpty){
        dataList.add(Users(name: nameController.text.toString(),phone: phoneController.text.toString(),street: streetController.text.toString(), villagename: villageController.text.toString(), pincode: pincodeController.text.toString(), district: districtController.text.toString(), state: stateController.text.toString()));
        nameController.clear();
        phoneController.clear();
        streetController.clear();
        villageController.clear();
        pincodeController.clear();
        districtController.clear();
        stateController.clear();
      }
    }
    Navigator.pop(context,dataList);
    notifyListeners();
    // var data=Users(name: nameController.text.toString(), phone: phoneController.text.toString(), street: streetController.text.toString(), villagename: villageController.text.toString(), pincode: pincodeController.text.toString(), district: districtController.text.toString(), state: stateController.text.toString());
  }

 void updateAddress(BuildContext context,int index,Users newUser){
    dataList[index]=Users(name: newUser.name, phone: newUser.phone, street: newUser.street, villagename: newUser.villagename, pincode: newUser.pincode, district: newUser.district, state: newUser.state);
    print("data updated successfully");
   Navigator.pop(context,dataList);
   notifyListeners();
 }

  void deleteAddress(int index){
    dataList.removeAt(index);
    notifyListeners();
  }
}

class Users{
  String name;
  String phone;
  String street;
  String villagename;
  String pincode;
  String district;
  String state;

  Users({
    required this.name,
    required this.phone,
    required this.street,
    required this.villagename,
    required this.pincode,
    required this.district,
    required this.state,
  });
}

