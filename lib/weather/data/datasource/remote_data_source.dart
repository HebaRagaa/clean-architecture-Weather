

 //داتا سورس هو المكان اللي بنجيب منه الداتا وهتكون ريموت
 //هستعمل باكيدج دايو او الاتش تيتي بي للتعامل مع الاندبوينت بتاع الايه بي اي
 //هل دلوقتي ابدا اشتغل مع الكونكريت امبلمينتشن ع طول واعمل كونيكت مع السيرفر واجيب الداتا واشتغل بيها ؟ ولا المفروض ايه
 //للي مش فاهم كونكريت امبليمنت يعني بعمل ميثود مثلا للجمع واخليها تريترن واحد وواحد ف كده كتبت ميثود كامله ف كلاس
//لكن الكونتراكت يعني ابستراكت ميثود جوا ابستراكت كلاس يعني تعاقد عشان اقدر استعمل الريموت داتا سورس
 import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:weather/core/utils/constance.dart';
import 'package:weather/weather/data/models/weather_model.dart';

abstract class BaseRemoteDataSource {
  //ياترى هتبقى فيوتشر ويزر اللي ف الانتيتز ف الدومين ولا ويزر موديل ؟
  //الموديل لانه اللي فيه الفروم جيسون وهنا انا بعمل فورمات للداتا اللي رجعالي
  Future<WeatherModel ?> getWeatherByCountryName(String countryName) ;
 }

 //فوق عملت الكونتراكت ودلوقت هعمل الكونكريت امبلمينت ولما اعمل امبلمينتس من الابستراكت
//لازم اعمل اوفر رايد لكل الابستراكت ميثود اللي موجوده ف الابستراكت كلاس
 class RemoteDataSource implements BaseRemoteDataSource {
  @override
  Future<WeatherModel ?> getWeatherByCountryName(String countryName) async{
   try {
    var responce = await Dio().get(
        '${AppConstance.baseUrl}/weather?q=$countryName&appid=${AppConstance.appKey}');
    print(responce);
    //وهنا هبعت الجيسون بتاعي وهنا هنعمل ديكود للداتا اللي رجعالي اللي هى الريسبونس دوت الداتا عشان شغالين مع دايو
    return WeatherModel.fromJson(json.decode(responce.data));
   } catch (e) {
    print(e);
    return null;
   }


  }

 }
