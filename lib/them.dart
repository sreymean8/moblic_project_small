import 'package:flutter/material.dart'
void main(){
  runApp (const MyApp());
}

  @override
  Widget build(BuildContext context) {
    return const Material(
      title : 'Can you see it ',
      debugShowCheckedModeBanner:false,
      home:const BlutChipScreen(),   
    );
  }
}
