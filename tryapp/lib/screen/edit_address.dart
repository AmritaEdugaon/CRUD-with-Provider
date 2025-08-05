import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/address_provider.dart';

class EditAddress extends StatefulWidget {
    final Users data;
    final int index;
  const EditAddress({super.key,required this.data,required this.index});

  @override
  State<EditAddress> createState() => _EditAddressState();
}

class _EditAddressState extends State<EditAddress> {

  var newnameController=TextEditingController();
  var newphoneController=TextEditingController();
  var newstreetController=TextEditingController();
  var newvillageController=TextEditingController();
  var newpincodeController=TextEditingController();
  var newdistrictController=TextEditingController();
  var newstateController=TextEditingController();

  @override
  void initState() {
     newnameController.text=widget.data.name;
     newphoneController.text=widget.data.phone;
     newstateController.text=widget.data.state;
     newvillageController.text=widget.data.villagename;
     newpincodeController.text=widget.data.pincode;
     newdistrictController.text=widget.data.district;
     newstateController.text=widget.data.state;
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<AddressProvider>(context);
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade200,
        title: Text("Edit details"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 10,right: 10,top: 10),
          child: Form(
            child: Column(
              spacing: 10,
              children: [
                TextFormField(
                  controller: newnameController,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your Name";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: newphoneController,
                  maxLength: 10,
                  decoration: InputDecoration(
                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your Phone Number";
                    }
                    if(!RegExp(r'^[0-9]{10}$').hasMatch(value)){
                      return "Please enter a valid 10-digit phone number";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: newstateController,
                  decoration: InputDecoration(
                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your Street";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: newvillageController,
                  decoration: InputDecoration(
                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your Village Name";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: newpincodeController,
                  maxLength: 6,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  keyboardType: TextInputType.numberWithOptions(),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your PinCode";
                    }
                    if(!RegExp(r'^[0-9]{6}$').hasMatch(value)){
                      return "Please enter a valid 6-digit pinCode";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: newdistrictController,
                  decoration: InputDecoration(
                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your District";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: newstateController,
                  decoration: InputDecoration(
                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your State";
                    }
                    return null;
                  },
                ),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.blue.shade400)),onPressed: () {
                    final updatedAddress = Users(
                        name: newnameController.text,
                        phone: newphoneController.text,
                        street: newstreetController.text,
                        villagename: newvillageController.text,
                        pincode: newpincodeController.text,
                        district: newdistrictController.text,
                        state: newstateController.text
                    );
                    provider.updateAddress(context,widget.index, updatedAddress);
                  }, child: Text("Save Now",style: TextStyle(color: Colors.black),)),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
