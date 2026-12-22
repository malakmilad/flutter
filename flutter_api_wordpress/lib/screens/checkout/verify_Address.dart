import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/models/order/order_model.dart';
import 'package:flutter_api_wordpress/services/woocommerce/customer/cubit/customer_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:wp_json_api/models/responses/wc_customer_info_response.dart';

class VerifyAddress extends StatefulWidget {
  const VerifyAddress({super.key});

  @override
  State<VerifyAddress> createState() => _VerifyAddressState();
}

class _VerifyAddressState extends State<VerifyAddress> {
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? address;
  String? address2;
  String? country;
  String? states;
  String? city;
  String? postcode;
  final _formKey = GlobalKey<FormBuilderState>();
  @override
  void initState() {
    super.initState();
    CustomerCubit.get(context).customerDetails(customerId: 4);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CustomerCubit, CustomerState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = CustomerCubit.get(context);
        return cubit.customerModel != null
            ? Scaffold(
                appBar: AppBar(
                  centerTitle: true,
                  title: const Text(
                    "Check Out",
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.redAccent,
                ),
                body: Padding(
                  padding: const EdgeInsets.all(10),
                  child: FormBuilder(
                    key: _formKey,
                    child: Column(
                      children: [
                        Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      firstName = value;
                                    },
                                    name: 'first_name',
                                    decoration: const InputDecoration(
                                      labelText: 'First Name',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      lastName = value;
                                    },
                                    name: 'last_name',
                                    decoration: const InputDecoration(
                                      labelText: 'Last Name',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      email = value;
                                    },
                                    name: 'email',
                                    decoration: const InputDecoration(
                                      labelText: 'email',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      phone = value;
                                    },
                                    name: 'phone',
                                    decoration: const InputDecoration(
                                      labelText: 'phone',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      address = value;
                                    },
                                    name: 'address',
                                    decoration: const InputDecoration(
                                      labelText: 'address',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      address = value;
                                    },
                                    name: 'address2',
                                    decoration: const InputDecoration(
                                      labelText: 'address2',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      country = value;
                                    },
                                    name: 'country',
                                    decoration: const InputDecoration(
                                      labelText: 'country',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      states = value;
                                    },
                                    name: 'state',
                                    decoration: const InputDecoration(
                                      labelText: 'state',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      city = value;
                                    },
                                    name: 'city',
                                    decoration: const InputDecoration(
                                      labelText: 'city',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: FormBuilderTextField(
                                    onChanged: (value) {
                                      postcode = value;
                                    },
                                    name: 'postcode',
                                    decoration: const InputDecoration(
                                      labelText: 'postcode',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Billing billing = Billing(
                                  firstName: firstName,
                                  lastName: lastName,
                                  email: email,
                                  phone: phone,
                                  address1: address,
                                  address2: address2,
                                  country: country,
                                  state: states,
                                  city: city,
                                  postcode: postcode,
                                );
                                Shipping shipping = Shipping(
                                  firstName: firstName,
                                  lastName: lastName,
                                  address1: address,
                                  address2: address2,
                                  country: country,
                                  state: states,
                                  city: city,
                                  postcode: postcode,
                                );
                                List<LineItems> lineItems = [
                                  LineItems(
                                    name: 'name',
                                    productId: 92,
                                    variationId: 105,
                                    quantity: 5,
                                    price: 20,
                                  ),
                                  LineItems(
                                    name: 'name',
                                    productId: 92,
                                    variationId: 106,
                                    quantity: 5,
                                    price: 20,
                                  ),
                                ];
                                cubit.createOrder(
                                  customerId: 4,
                                  total: '1000',
                                  paymentMethod: 'test',
                                  lineItems: lineItems,
                                  billing: billing,
                                  shipping: shipping,
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                width: 100,
                                height: 50,
                                child: const Center(
                                  child: Text(
                                    'pay',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              )
            : const Center(child: CircularProgressIndicator());
      },
    );
  }
}
