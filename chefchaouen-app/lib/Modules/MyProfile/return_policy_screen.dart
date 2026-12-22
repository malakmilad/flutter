import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ReturnPolicyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(
              AppLocalizations.of(context)!.policy_privacy,
            ),
            centerTitle: true,
            leading: backScreen(context: context),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(15.0),
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                Align(
                  alignment: cubit.language == 'ar'
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Text(
                    AppLocalizations.of(context)!
                        .products_that_cannot_be_exchanged,
                    style: Theme.of(context).textTheme.headline1,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!
                      .products_ordered_in_order_and_purchased_at_the_request_of_the_customer,
                  style: Theme.of(context).textTheme.bodyText1,
                ),
                Align(
                  alignment: cubit.language == 'ar'
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Text(
                    AppLocalizations.of(context)!.policies,
                    style: Theme.of(context).textTheme.headline1,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!
                      .products_purchased_online_can_only,
                  style: Theme.of(context).textTheme.bodyText1,
                ),
                Align(
                  alignment: cubit.language == 'ar'
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Text(
                    AppLocalizations.of(context)!.exchanges_process,
                    style: Theme.of(context).textTheme.headline1,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!
                      .if_you_would_like_to_exchange_any_products,
                  style: Theme.of(context).textTheme.bodyText1,
                ),
                Container(
                  color: Colors.white,
                  padding: EdgeInsets.all(20.0),
                  child: Table(
                    border: TableBorder.all(color: Colors.black),
                    children: [
                      TableRow(
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              AppLocalizations.of(context)!
                                  .country_payment_method,
                              style: Theme.of(context).textTheme.headline1,
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              AppLocalizations.of(context)!.credit_card,
                              style: Theme.of(context).textTheme.headline1,
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              AppLocalizations.of(context)!.debit_card_knet,
                              style: Theme.of(context).textTheme.headline1,
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              AppLocalizations.of(context)!.sadad_ksa_only,
                              style: Theme.of(context).textTheme.headline1,
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              AppLocalizations.of(context)!.cash_on_delivery,
                              style: Theme.of(context).textTheme.headline1,
                            ),
                          ),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(
                            AppLocalizations.of(context)!.kuwait,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.credit_card,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.knet,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.not_available,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.not_available,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(
                            AppLocalizations.of(context)!.united_arab_emirates,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.credit_card,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.debit_card,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.not_available,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.not_available,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(
                            AppLocalizations.of(context)!.saudi_arabia,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.credit_card,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.debit_card,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.sadad,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                          Text(
                            AppLocalizations.of(context)!.not_available,
                            style: Theme.of(context).textTheme.bodyText1,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: cubit.language == 'ar'
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Text(
                    AppLocalizations.of(context)!.cancellation,
                    style: Theme.of(context).textTheme.headline1,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!
                      .if_you_wish_to_cancel_your_order,
                  style: Theme.of(context).textTheme.bodyText1,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
