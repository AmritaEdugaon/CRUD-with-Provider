import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/address_provider.dart';

class AddAddress extends StatefulWidget {
  const AddAddress({super.key});

  @override
  State<AddAddress> createState() => _AddAddressState();
}
class _AddAddressState extends State<AddAddress> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<AddressProvider>(context);
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade400,
        title: Text("Add new details",style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: provider.formKey,
          child: Padding(
            padding: const EdgeInsets.only(left: 10,right: 10,top: 10),
            child: Column(
              spacing: 10,
              children: [
                TextFormField(
                  controller: provider.nameController,
                  decoration: InputDecoration(hintText: "Enter name",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
                  validator: (value){
                    if(value==null||value.isEmpty){
                      return "Please Enter Your Name";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: provider.phoneController,
                  maxLength: 10,
                  decoration: InputDecoration(hintText: "Enter Phone Number",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
                  keyboardType: TextInputType.numberWithOptions(),
                  validator: (value) {
                    if(value==null||value.isEmpty){
                      return "Please Enter Your Phone Number";
                    }
                    if(!RegExp(r'^[0-9]{10}$').hasMatch(value)){
                      return "Please enter a valid 10-digit phone number";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: provider.streetController,
                  decoration: InputDecoration(hintText: "Enter Street",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your Street";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: provider.villageController,
                  decoration: InputDecoration(hintText: "Enter Your Village Name",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your Village Name";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: provider.pincodeController,
                  maxLength: 6,
                  decoration: InputDecoration(hintText: "Enter Your Pincode",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if(value==null||value.isEmpty){
                      return "Please Enter Your PinCode";
                    }
                    if(!RegExp(r'^[0-9]{6}$').hasMatch(value)){
                      return "Please enter a valid 6-digit pincode";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: provider.districtController,
                  decoration: InputDecoration(hintText: "Enter Your District",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your District";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: provider.stateController,
                  decoration: InputDecoration(hintText: "Enter Your State",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your State";
                    }
                    return null;
                  },
                ),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(style: ButtonStyle(backgroundColor:WidgetStatePropertyAll(Colors.blue.shade400)),onPressed: () async{
                    provider.addAddress(context);
                  }, child: Text("Add Now",style: TextStyle(color: Colors.black),)),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
