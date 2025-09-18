import 'package:get/get.dart';
import 'package:sporty_app/utils/app_images.dart';

class OnboardingController extends GetxController {
  var currentPage = 0.obs;
  var centerImage = kStadium1.obs;
  var leftImage = kStadium2.obs;
  var rightImage = kStadium2.obs;

  void setCurrentPage(int page) {
    currentPage.value = page;
  }

  void swapLeft() {
    var temp = centerImage.value;
    centerImage.value = leftImage.value;
    leftImage.value = temp;
  }

  void swapRight() {
    var temp = centerImage.value;
    centerImage.value = rightImage.value;
    rightImage.value = temp;
  }
}
