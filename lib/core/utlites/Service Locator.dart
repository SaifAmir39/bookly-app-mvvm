import 'package:get_it/get_it.dart';

import '../../Features/Home/data/repos/Home repos Implementions.dart';
import 'Api Services.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<Homerepoimplemention>(Homerepoimplemention(Apiservices()));
}