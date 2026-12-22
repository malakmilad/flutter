import 'package:cached_network_image/cached_network_image.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: ChatComponent(),
      appBar: AppBar(
        title: Text(getLang(context).about_place,
            style: Theme.of(context).textTheme.headline1),
        centerTitle: true,
        leading: backScreen(context: context),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Image.asset(
              "assets/images/about_us_image.jpg",
            ),
            SizedBox(
              height: heightResponsive(
                context,
                35.0,
              ),
            ),
            getLang(context).localeName == "en"
                ? _buildEnglish(context)
                : _buildArabic(context)
          ],
        ),
      ),
    );
  }

  _buildEnglish(BuildContext context) {
    return Column(children: [
      buildServiceItem(context, "What is Chefchaoun?",
          "Chefchaoun is a multi-activity company that is operating based on a strong social mission."),
      SizedBox(
        height: 25,
      ),
      buildServiceItem(context, "",
          "It aims to fulfill the needs of startups by providing a cozy, inspiring, and at the same time, professional venue, where they can work on their projects, also providing them with a space to collaborate and take initiatives with other entities, believing it will be a chance for learning and sharing experiences."),
      SizedBox(
        height: 25,
      ),
      buildServiceItem(context, "",
          "On the other side , we provide learning services like workshops and courses and digital marketing services."),
      SizedBox(
        height: 25,
      ),
      buildServiceItem(context, "",
          "The most attractive service we provide is the astronomy trips, as a unique experience to watch clearly the stars , milky way galaxy , planets and constellations. "),
      SizedBox(
        height: 25,
      ),
      buildServiceItem(
          context, "", "Want to know more? Take a look at the website!"),
    ]);
  }

  _buildArabic(BuildContext context) {
    return Column(children: [
      buildServiceItem(context, "من نحن؟",
          "شفشاون هي شركة متعددة الأنشطة تعمل على أساس رسالة اجتماعية."),
      SizedBox(
        height: 25,
      ),
      buildServiceItem(context, "",
          "تهدف شفشاون إلى تلبية احتياجات الشركات الناشئة من خلال توفير مكان مريح وملهم وفي نفس الوقت احترافي ، حيث يمكنكم العمل في مشاريعكم ، كما نوفر  مساحة للتعاون مع المبادرات مع الكيانات الأخرى ، إيماناََ منا بخلق فرص التعلم وتبادل الخبرات."),
      SizedBox(
        height: 25,
      ),
      buildServiceItem(context, "",
          "من ناحية أخرى ، نقدم خدمات تعليمية مثل ورش العمل والدورات وخدمات التسويق الرقمي."),
      SizedBox(
        height: 25,
      ),
      buildServiceItem(context, "",
          "الخدمة الأكثر جاذبية التي نقدمها هي رحلات الرصد الفلكي ، كتجربة فريدة لمشاهدة النجوم بوضوح ، مجرة درب التبانة ، الكواكب والأبراج."),
      SizedBox(
        height: 25,
      ),
      buildServiceItem(context, "", "تريد معرفة المزيد؟ الق نظرة على الموقع!"),
    ]);
  }

  Widget buildServiceItem(
    context,
    String title,
    String content,
  ) =>
      Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(
              20.0,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                15.0,
              ),
              color:
                  AppCubit.get(context).isDark ? secondaryColor : primaryColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                title.isEmpty
                    ? Container()
                    : Text(
                        title,
                        textAlign: getLang(context).localeName == "en"
                            ? TextAlign.left
                            : TextAlign.right,
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                title.isEmpty
                    ? Container()
                    : SizedBox(
                        height: 25,
                      ),
                Text(
                  content,
                  textAlign: getLang(context).localeName == "en"
                      ? TextAlign.left
                      : TextAlign.right,
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      );
}
