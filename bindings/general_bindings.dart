import 'package:get/get.dart';
import 'package:urban_bazar/common/widgets/network/network_manager.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies(){
    Get.put(NetworkManager());
  }
}