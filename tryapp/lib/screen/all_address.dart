import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tryapp/screen/add_address.dart';
import '../provider/address_provider.dart';
import 'edit_address.dart';
class AllAddress extends StatefulWidget {
  const AllAddress({super.key});

  @override
  State<AllAddress> createState() => _AllAddressState();
}

class _AllAddressState extends State<AllAddress> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<AddressProvider>(context,listen: false);

    var screenHeight=MediaQuery.of(context).size.height;
    var screenWidth=MediaQuery.of(context).size.width;
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade400,
        title: Text("All Address",style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
         PopupMenuButton(color: Colors.blue.shade50,itemBuilder: (context) => [
           PopupMenuItem(child:Text("Add New Address"),onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) => AddAddress(),));
           },),
           PopupMenuItem(child: Text("Logout"),onTap: () {
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.blue.shade50,content: Text("Logout Successfully",
               style: TextStyle(color: Colors.black),))
             );
           },),
         ],)
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(backgroundColor:  Colors.blue.shade400,onPressed: () async{
        var result=await Navigator.push(context, MaterialPageRoute(builder: (context) => AddAddress(),));
        provider.dataList.add(result);
      },child: Icon(Icons.add,color: Colors.white),),

      body: Consumer<AddressProvider>(
        builder: (BuildContext ctx, value, child) {
          return ListView.separated(
            itemCount: value.dataList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: screenHeight/4,
                    width: screenWidth/0.8,
                    decoration: ShapeDecoration(shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),color: Colors.blue.shade50,),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Name: ${value.dataList[index].name}",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 15),),
                          Text("${value.dataList[index].state},${value.dataList[index].villagename}, ${value.dataList[index].pincode}",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 15),),
                          Text("${value.dataList[index].district},${value.dataList[index].state}",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 15),),
                          Text("Phone Number: ${value.dataList[index].phone}",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 15),),
                          Column(
                           children: [
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 SizedBox(
                                   child: ElevatedButton(
                                       style: ButtonStyle(
                                           shape:WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10),side: BorderSide(width: 1)))
                                       ),
                                       onPressed: () async{
                                         var result=await Navigator.push(context, MaterialPageRoute(builder: (context) =>EditAddress(data: provider.dataList[index], index: index,),));
                                         // setState(() {
                                         //   datalist[index]=result;
                                         // });
                                         provider.dataList[index]=result;
                                       }, child: Text("Edit address",style: TextStyle(color: Colors.black),)
                                   ),
                                 ),
                                 IconButton(onPressed: () {
                                   provider.deleteAddress(index);
                                 }, icon: Icon(Icons.delete,color: Colors.red,)),

                               ],
                             )
                           ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }, separatorBuilder: (context, index) => SizedBox(height: 1,));
        },
      ),
    ));
  }
}
