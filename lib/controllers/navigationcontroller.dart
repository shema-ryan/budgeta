import 'package:flutter_riverpod/legacy.dart';



class Navigationcontroller extends StateNotifier<int>{
  Navigationcontroller(): super(0);
  void navigateTo({required int index})=> state = index ;
}

final navigationControllerProvider= StateNotifierProvider<Navigationcontroller , int>((ref)=>Navigationcontroller());