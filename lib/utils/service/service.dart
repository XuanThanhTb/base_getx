import 'dart:math';

class ServiceUtils {
  ServiceUtils._();

  static int getRandomSalt(int fromTo) {
    Random random = Random();
    return random.nextInt(fromTo);
  }

  ///
  ///
  static String getRandomRating() {
    List<double> numberList = [4.5, 2.3, 4.2, 4.7, 4.3, 4.8, 4.1];
    Random random = Random();
    int randomIndex = random.nextInt(numberList.length);
    return numberList[randomIndex].toString();
  }
}
