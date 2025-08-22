

  //concrete implmention in MVVN في الكلين اركتيكتشر يعني بفصل اللوجيك عن الفيو اللي هى الاسكرينز او اليو اي
  //ف الداتا لاير هعمل concrete implementationيعني تنفيذ وتحقيق ملموس

  //بس هنا هعمل contracte بالعربي تعاقد بين الدومين لاير واي لاير تانيه محتاجه تستخدم الدومين ده وهعمل كده الكلاس ابستراكت
 //وابستراكت كلاس يعني هعمل جواه ابستراكت ميثود فقط لا غير مش هكتب جوه الميثود دي اي امبلمنتيشن
 import 'package:weather/weather/domain/entities/weather.dart';

abstract class BaseWeatherRepository {
  //دلوقتي هعمل ابستراكت ميثود والافضل احدد الريتيرن بتاعها اللي هو هيكون الويزر اللي جاي من الانتيتي وهتكون فيوتشر عشان هستنى الداتا
 Future<Weather>getWeatherByCityName(String cityName) ;

 }

