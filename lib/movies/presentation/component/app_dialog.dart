import 'package:material_ui/material_ui.dart';

class AppDialog extends StatelessWidget {
  final String title,decription,buttonText;
  final Widget image;

  const AppDialog({super.key, required this.title,
    required this.decription,
    required this.buttonText,
    required this.image,});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.grey[800],
      elevation: 8,
      shape:RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ) ,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              decription,
              textAlign: TextAlign.center,
            ),

          ),
          image,
          TextButton(
            onPressed: (){
              Navigator.pop(context);
            },
            child:Text(buttonText,style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),) ,
          ),
        ],
      ),
    );
  }
}