class PaymentModel {
  String? id;
  String? name;
  String? description;
  String? logo;
  String? route;
  Function()? onTap; // Make onTap a nullable function
  bool? isRouteRedirect;

  PaymentModel({
    required this.id,
    required this.name,
    required this.description,
    required this.logo,
    required this.route,
    this.onTap, // Make onTap nullable in the constructor
    required this.isRouteRedirect,
  });
}

class PaymentMethodList {
  late List<PaymentModel> paymentsList;
  late List<PaymentModel> cashLists;
  PaymentMethodList() {
    paymentsList = [
      PaymentModel(
        id: "paypal",
        name: "paypal",
        description: "click to pay with PayPal",
        logo: "assets/images/pngtree-paypal-logo-icon-png-image_3593258.jpg",
        route: "/paypal",
        onTap: () {},
        isRouteRedirect: true,
      ),
    ];
    cashLists = [
      PaymentModel(
        id: "cash",
        name: "cash",
        description: "click to pay with cash",
        logo: "assets/images/money.jpg",
        route: "/orderSuccess",
        onTap: () {},
        isRouteRedirect: false,
      ),
    ];
  }
  List<PaymentModel> get paymentList => paymentsList;
  List<PaymentModel> get cashList => cashLists;
}
