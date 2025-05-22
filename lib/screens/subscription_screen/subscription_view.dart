import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/subscription_screen/subscription_viewModel.dart';
import 'package:hrflex/screens/subscription_screen/subscription_widget.dart';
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
      builder: (context, viewModel, child) {
        return Scaffold(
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
                        fontSize:
                            MediaQuery.maybeTextScalerOf(context)?.scale(54) ??
                                54)),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Text(
                        "Premium Access",
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Get more responses and increase your chance of going on a date.",
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          subscriptionWidget.subscriptionCard(
                            index: 0,
                            selectedIndex: viewModel.selectedIndex,
                            height: height,
                            width: width,
                            days: "3",
                            price: "25 \$",
                            discount: "5",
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
                            price: "10 \$",
                            isPopular: true,
                            fun: () {
                              viewModel.selectedIndex = 1;
                              viewModel.notifyListeners();
                            },
                          ),
                          subscriptionWidget.subscriptionCard(
                            index: 2,
                            selectedIndex: viewModel.selectedIndex,
                            height: height,
                            width: width,
                            days: "12",
                            price: "100 \$",
                            discount: "20",
                            fun: () {
                              viewModel.selectedIndex = 2;
                              viewModel.notifyListeners();
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                      Text(
                        "The subscription is optional and gives you access to advanced features in the app. The subscription is auto-renewable...",
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                        textAlign: TextAlign.center,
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
                () {},
              ),
            ));
      },
    );
  }
}
