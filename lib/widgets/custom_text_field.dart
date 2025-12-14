


import 'package:flutter/material.dart';
import 'package:task_manager/utils/constant.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.icon,
    required this.hintText,
    this.isPassword = false,

    this.keyboardType = TextInputType.text,
    this.validator,
  });

  final TextEditingController controller;
  final IconData icon;
  final String hintText;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        focusColor:AppColors.lightGray, 
        hoverColor:AppColors.lightGray ,
        focusedErrorBorder: OutlineInputBorder( 
        
       
           borderRadius:  BorderRadius.all(Radius.circular(17)),
          borderSide: BorderSide(
            width: 2,
         color: AppColors.lightGray, 
          ),), 
       
         errorBorder: OutlineInputBorder( 
        
       
           borderRadius:  BorderRadius.all(Radius.circular(17)),
          borderSide: BorderSide(
            width: 2,
         color: Colors.red
          ),),
        
        focusedBorder: OutlineInputBorder(  
           borderRadius:  BorderRadius.circular(17),
          borderSide: BorderSide(
            
         color: AppColors.lightGray
          ),
          
          ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(
      
        color: AppColors.lightGray
      ),
      
      borderRadius: BorderRadius.circular(17),
    ),
        hintText: hintText,
        filled: true,
        fillColor: AppColors.lightGray,
        hintStyle: TextStyle(color: AppColors.textGray),
        prefixIcon: Icon(icon, color: AppColors.textGray),
        // contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        border: InputBorder.none,
      ),
    );
  }
}
