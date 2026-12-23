import 'package:bookly/core/utils/styles.dart';
import 'package:flutter/material.dart';

void customSnackBar(context, String text){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text, style: Styles.titleStyle16), duration: const Duration(seconds: 3)));
}