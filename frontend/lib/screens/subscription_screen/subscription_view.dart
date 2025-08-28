import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/subscription_screen/subscription_viewModel.dart';
import 'package:hrflex/screens/subscription_screen/subscription_widget.dart';
import 'package:hrflex/services/revenueCat_service.dart';
import 'package:stacked/stacked.dart';

class SubscriptionView extends StatelessWidget {
  const SubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    CommonWidgets commonWidgets = CommonWidgets();
    SubscriptionWidget subscriptionWidget = SubscriptionWidget();
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => SubscriptionViewmodel(),
      onViewModelReady: (viewModel) => viewModel.init(),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
                backgroundColor: Colors.white,
                body: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // logo
                    CommonWidgets().AppLogo(height * 0.1, height * 0.015),

                    // title
                    Text("HRFLEX",
                        style: TextStyle(
                            fontFamily: "MerriweatherSans",
                            fontStyle: FontStyle.italic,
                            fontSize: MediaQuery.maybeTextScalerOf(context)
                                    ?.scale(54) ??
                                54)),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          const Text(
                            "Premium Access",
                            style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Subscribe to the HRFLex!",
                            style: TextStyle(fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              subscriptionWidget.subscriptionCard(
                                index: 0,
                                selectedIndex: viewModel.selectedIndex,
                                height: height,
                                width: width,
                                days: "12",
                                price:
                                    "${viewModel.annual?.storeProduct.currencyCode} ${viewModel.annualTotalDiscount}",
                                discount:
                                    "${viewModel.annual?.storeProduct.currencyCode} ${viewModel.annualTotalPriceAfterDiscoundPrice}",
                                fun: () {
                                  viewModel.selectedIndex = 0;
                                  viewModel.notifyListeners();
                                },
                              ),
                              subscriptionWidget.subscriptionCard(
                                index: 1,
                                selectedIndex: viewModel.selectedIndex,
                                height: height,
                                width: width,
                                days: "1",
                                price:
                                    "${viewModel.annual?.storeProduct.currencyCode} ${viewModel.monthly?.storeProduct.price}",
                                isPopular: true,
                                fun: () {
                                  viewModel.selectedIndex = 1;
                                  viewModel.notifyListeners();
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          const Text(
                            "Subscribe to get complete access of the HRFlex, where you can manage your company's chores easily and effectively.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: "urbanist",
                              fontWeight: FontWeight.normal,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                bottomNavigationBar: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.02,
                  ),
                  child: commonWidgets.PrimaryButton(
                    height * 0.065,
                    width,
                    "Subscription",
                    primaryLinear2,
                    Colors.white,
                    () {
                      if (viewModel.selectedIndex == 0) {
                        log("[Subscription log] yearly_plan selected");
                        viewModel.makePurchase(viewModel.annual!, context);
                        viewModel.showSuccessDialog(context);
                      } else if (viewModel.selectedIndex == 1) {
                        log("[Subscription log] monthly selected");
                        viewModel.makePurchase(viewModel.monthly!, context);
                        // viewModel.showSuccessDialog(context);
                      }

                      // Navigator.pushNamedAndRemoveUntil(
                      //   context,
                      //   "/company_home",
                      //   (route) => false,
                      // );
                    },
                  ),
                )),
            viewModel.isLoading == true
                ? CommonWidgets().loadingAnimation(height, width)
                : Container(),
          ],
        );
      },
    );
  }
}
