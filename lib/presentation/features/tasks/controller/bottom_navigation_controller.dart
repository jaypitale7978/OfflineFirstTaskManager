import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class BottomNavigationController extends GetxController{
  final RxInt _currentIndex = 0.obs;

   void indexChanging(int index){
    _currentIndex.value = index;
  }
  int get currentIndex => _currentIndex.value;
}