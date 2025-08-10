import 'category_data.dart';
import 'package:easy_localization/easy_localization.dart';

class ServiceData {
  final int id;
  final String title;
  final String image;
  final String description;
  final List<String>? servicesNames;
  final List<CategoryData> categories;

  ServiceData({
    required this.id,
    required this.title,
    required this.image,
    required this.description,
    required this.categories,
    this.servicesNames,
  });
}

List<ServiceData> getServicesData() {
  return [
    ServiceData(
      id: 1,
      title: "advertising".tr(),
      image: "assets/images/info-ad.png",
      description: "advertisingDescription".tr(),
      servicesNames: [
        "advertisingService1".tr(),
        "advertisingService2".tr(),
        "advertisingService3".tr(),
      ],
      categories: [
        CategoryData(
          title: 'designBusinessCards'.tr(),
          image: 'assets/images/cards.png',
          description: 'designBusinessCardsDesc'.tr(),
        ),
        CategoryData(
          title: 'promotionalVideos'.tr(),
          image: 'assets/images/video.png',
          description: 'promotionalVideosDesc'.tr(),
        ),
        CategoryData(
          title: 'posterDesign'.tr(),
          image: 'assets/images/posters (2).png',
          description: 'posterDesignDesc'.tr(),
        ),
        CategoryData(
          title: 'roadAdvertisements'.tr(),
          image: 'assets/images/outscreen.png',
          description: 'roadAdvertisementsDesc'.tr(),
        ),
      ],
    ),
    ServiceData(
      id: 2,
      title: "informationTechnology".tr(),
      image: "assets/images/info-tech.png",
      description: "informationTechnologyDescription".tr(),
      servicesNames: ["itService1".tr(), "itService2".tr(), "itService3".tr()],
      categories: [
        CategoryData(
          title: 'dataAnalysisTitle'.tr(),
          image: 'assets/images/database.png',
          description: 'dataAnalysisDesc'.tr(),
        ),
        CategoryData(
          title: 'uiDesign'.tr(),
          image: 'assets/images/ui.png',
          description: 'uiDesignDesc'.tr(),
        ),
        CategoryData(
          title: 'webDevelopment'.tr(),
          image: 'assets/images/code.png',
          description: 'webDevelopmentDesc'.tr(),
        ),
        CategoryData(
          title: 'appDevelopment'.tr(),
          image: 'assets/images/smartphone.png',
          description: 'appDevelopmentDesc'.tr(),
        ),
      ],
    ),
    ServiceData(
      id: 3,
      title: "digitalMarketing".tr(),
      image: "assets/images/info-business.png",
      description: "digitalMarketingDescription".tr(),
      categories: [
        CategoryData(
          title: 'socialMediaManagement'.tr(),
          image: 'assets/images/social_media_admin.jpg',
          description: 'socialMediaManagementDesc'.tr(),
        ),
        CategoryData(
          title: 'contentWritingTitle'.tr(),
          image: 'assets/images/content_writer.jpg',
          description: 'contentWritingDesc'.tr(),
        ),
        CategoryData(
          title: 'digitalAds'.tr(),
          image: 'assets/images/adss.png',
          description: 'digitalAdsDesc'.tr(),
        ),
        CategoryData(
          title: 'seo'.tr(),
          image: 'assets/images/seo.png',
          description: 'seoDesc'.tr(),
        ),
      ],
    ),
    ServiceData(
      id: 4,
      title: "electronicServices".tr(),
      image: "assets/images/info-elec.png",
      description: "electronicServicesDescription".tr(),
      categories: [
        CategoryData(
          title: 'ecommerceStores'.tr(),
          image: 'assets/images/ecommerce.png',
          description: 'ecommerceStoresDesc'.tr(),
        ),
        CategoryData(
          title: 'interactiveForms'.tr(),
          image: 'assets/images/eforms.png',
          description: 'interactiveFormsDesc'.tr(),
        ),
        CategoryData(
          title: 'onlineBooking'.tr(),
          image: 'assets/images/booking.png',
          description: 'onlineBookingDesc'.tr(),
        ),
        CategoryData(
          title: 'governmentTransactions'.tr(),
          image: 'assets/images/gov.png',
          description: 'governmentTransactionsDesc'.tr(),
        ),
      ],
    ),
    ServiceData(
      id: 5,
      title: "promotionalGifts".tr(),
      image: "assets/images/info-gifts.png",
      description: "promotionalGiftsDescription".tr(),
      categories: [
        CategoryData(
          title: 'customPromotionalGifts'.tr(),
          image: 'assets/images/gifts1.png',
          description: 'customPromotionalGiftsDesc'.tr(),
        ),
        CategoryData(
          title: 'eventGifts'.tr(),
          image: 'assets/images/gifts2.png',
          description: 'eventGiftsDesc'.tr(),
        ),
        CategoryData(
          title: 'logoDesignPrinting'.tr(),
          image: 'assets/images/gifts3.png',
          description: 'logoDesignPrintingDesc'.tr(),
        ),
      ],
    ),
    ServiceData(
      id: 6,
      title: "studentServices".tr(),
      image: "assets/images/info-student.png",
      description: "studentServicesDescription".tr(),
      categories: [
        CategoryData(
          title: 'spssAnalysis'.tr(),
          image: 'assets/images/stats.png',
          description: 'spssAnalysisDesc'.tr(),
        ),
        CategoryData(
          title: 'presentations'.tr(),
          image: 'assets/images/prisnts.png',
          description: 'presentationsDesc'.tr(),
        ),
        CategoryData(
          title: 'academicResearch'.tr(),
          image: 'assets/images/reserch.png',
          description: 'academicResearchDesc'.tr(),
        ),
        CategoryData(
          title: 'copyingPrinting'.tr(),
          image: 'assets/images/paint.png',
          description: 'copyingPrintingDesc'.tr(),
        ),
      ],
    ),
    ServiceData(
      id: 7,
      title: "screensAndBoards".tr(),
      image: "assets/images/screens-bg.jpg",
      description: "screensBoardsDescription".tr(),
      servicesNames: [
        "screensBoardsService1".tr(),
        "screensBoardsService2".tr(),
        "screensBoardsService3".tr(),
        "screensBoardsService4".tr(),
      ],
      categories: [
        CategoryData(
          title: 'indoorScreens'.tr(),
          image: 'assets/images/screen1.png',
          description: 'indoorScreensDesc'.tr(),
        ),
        CategoryData(
          title: 'outdoorScreens'.tr(),
          image: 'assets/images/outscreen.png',
          description: 'outdoorScreensDesc'.tr(),
        ),
        CategoryData(
          title: 'flexibleScreens'.tr(),
          image: 'assets/images/screen3.png',
          description: 'flexibleScreensDesc'.tr(),
        ),
      ],
    ),
    ServiceData(
      id: 8,
      title: "engineeringPlans".tr(),
      image: "assets/images/print.png",
      description: "engineeringPlansDescription".tr(),
      servicesNames: [
        "engineeringPlansService1".tr(),
        "engineeringPlansService2".tr(),
        "engineeringPlansService3".tr(),
      ],
      categories: [],
    ),
  ];
}

// Keep the old variable for backward compatibility
final List<ServiceData> servicesData = getServicesData();
