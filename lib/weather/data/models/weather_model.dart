//ف الداتا ف الموديلز بسمي ويزر موديل لكن ف الانتيتز ف الدومين بسمي ويزر بس
//وطبعا هستعمل الويزر اللي ف الانتيتز هنا
import 'package:weather/weather/domain/entities/weather.dart';

class WeatherModel extends Weather {

  WeatherModel(
    super.id,
    super.cityName,
    super.main,
    super.description,
    super.pressure,
  );

  //وطبعا انت عشان تكريت فروم جيسون بتقول فاكتوري يعني خد لي اوبجيكت جديد من الويزر موديل ده
 //=> يعني هنريترن الويزر مودجيل بتاعنا ونبدء نشتغل مع البروبيرتز بتاعته اللي هى السيتي والمين و..هكذا 
  factory WeatherModel.fromJson(Map<String, dynamic> json) => WeatherModel
      (
         json['id'] ,
         json['name'],                    // اسم المدينة
          //هنلاقي المين مش دايركت دا جوا الويزر اللي بيحتوي ع ليست وجواها مجموعه من الاوبجيكت وهى ف اول اوبجيكت فهنقول زيرو
          json['weather'][0]['main'],
          json['weather'][0]['description'],
          //هنا البريجر ف المين والمين دي اوبجيكت ع طول فبكتبه وبكتب اللي محتاجه منه ع طول
          json['main']['pressure'],
      );

}
