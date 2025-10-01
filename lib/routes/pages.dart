import 'package:get/get_navigation/get_navigation.dart';
import 'package:latihan2_11pplg2/pages/contact_page.dart';
import 'package:latihan2_11pplg2/binding/contact_binding.dart';
import 'routes.dart';


class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.contactPage, page: () => ContactPage(), binding: ContactBinding()),
  ];
}