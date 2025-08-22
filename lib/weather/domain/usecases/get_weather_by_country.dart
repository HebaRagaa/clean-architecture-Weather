

 // بسال نفسي كديفلوبر انا عايز ايه او هعمل ايه وهنا هجيب الطقس باستخدام الكنتري نيم
 //والوز كيس هي البريدج اللي من خلاله البرزينتشن بيتواصل مع الدومين
 //يبقى اليوظزر كيس هو اللي بستعمله ف البرزنتيشن لاير عشان ابدء اجيب الداتا واعمل امر معين
 import 'package:weather/weather/domain/entities/weather.dart';
import 'package:weather/weather/domain/repository/base_weather_repository.dart';

class GetWeatherByCountryName {
  //اي ابستراكت كلاس مينفعش اخد منه اوبجيكت فبس هعمله ريفرنس
 final BaseWeatherRepository repository ;

 //وهاجي هنا هعمل الكونستراكتور بتاعي اللي هستقبل فيه الريبوزتري ده
 GetWeatherByCountryName(this.repository) ;

 //ودلوقتي هعمل ميثود بتنادي ع الميثود اللي موجوده ف الريبوزتري اللي هى جيت ويزر باي كنتري وده باستخدام اليوز كيس اللي لسه عاملها
 //هسميها اكسكيوت اللي هى اعمل الامر الفلاني وجواها هعمل استرنج هستقبل فيه السيتي نيم و ريترن للانتيتز اللي عملتها
 Future<Weather> execute (String cityName) async {
   //واليوز نيم هجيبها منين ؟ هبعتها من البرزنتيشن لليوزر كيس وبالفعل اليوزر كيس بتتعامل مع الريبوزتري اللي ف الدومين
  //ولو رجعنا للجيت ويزر باي سيتي نيم هنلاقيها بتريترن فيوتشر ويزر فهنعمل الاكسكيوت نفس الكلام
   return await repository.getWeatherByCityName(cityName) ;
 }

 }

