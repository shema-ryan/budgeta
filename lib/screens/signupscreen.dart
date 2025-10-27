import 'package:auto_size_text/auto_size_text.dart';
import 'package:budgeta/controllers/sharedcontroller.dart';
import 'package:budgeta/models/errormodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  late String userName;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: RichText(
          text: TextSpan(
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
            children: [
              const TextSpan(text: 'Give'),
              const TextSpan(
                text: ' Budgeta ',
                style: TextStyle(color: Color(0xff2E9CA6)),
              ),
              const TextSpan(text: 'Your name.'),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: height * 0.5,
                  child: SvgPicture.asset('assets/images/person.svg'),
                ),
                TextFormField(
                  onSaved: (value) {
                    userName = value!;
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'required';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    filled: true,
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Theme.of(context).primaryColor,
                        width: 1,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    fillColor: Colors.grey.shade200,
                    prefixIcon: const Icon(Icons.person),
                    labelText: 'user name',
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        // let's store our userName
                       if(context.mounted) {
                         insertName(userName: ('userName', userName))
                            .then((_) => GoRouter.of(context).go('/'))
                            .catchError((error) => showError(error));
                       }
                      }
                    },
                    child: const AutoSizeText('Submit'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
