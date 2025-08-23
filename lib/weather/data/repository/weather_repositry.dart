

 //هنمشي بمبدا الريموت داتا سورس باني هسمي بيز ويزر ريبو ف الدومين وهنا ف الداتا هيبقى ويزر ريبو
//وبنفس الطريقه هتعمل امبلمينت للبيز 
 import 'package:weather/weather/data/datasource/remote_data_source.dart';
import 'package:weather/weather/domain/entities/weather.dart';
import 'package:weather/weather/domain/repository/base_weather_repository.dart';

class WeatherRepository implements BaseWeatherRepository {
  //المفروض هستقبل من الريموت داتا سورس ف هنادي عليه
  final BaseRemoteDataSource baseRemoteDataSource ;

  WeatherRepository(this.baseRemoteDataSource);

  //دي طريقة اسامه الجندي بس عاطيه ايرور ف اللي تحت شات
 //  @override
 //  Future<Weather> getWeatherByCityName(String countryName) async{
 //    //المفروض بريترن ويزر موديل من الجيت ويزر كنتري نيم
 //    //طبعا الريتيرن والنل اتشيك دي غلط جدا ولكن عشان يفهمنا جزء معين بس
 // return(await baseRemoteDataSource.getWeatherByCountryName(countryName)) ! ;
 // //احنا عملنا جيت ويزر باي كنتري نيم واستقبلنا الاسترنج كنتري نيم وهنادي ع الايند بوينت او الايه بي اي اللي احنا بنتعامل معاها
 //  //الداتا اللي رجعالي راجعه ف موديل ف انا اقدر اريترنه عن طريق انتيتي(اللي هي فيوتشر ويزر)مفيش مشكله لان الموديل معموله اكستيند من الانتيتي دي
 //  }

  @override
  Future<Weather> getWeatherByCityName(String countryName) async {
    final weather = await baseRemoteDataSource.getWeatherByCountryName(countryName);
    if (weather == null) {
      throw Exception("No weather data found for $countryName");
    }
    return weather;
  }
}
