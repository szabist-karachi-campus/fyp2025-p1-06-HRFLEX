import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inital_setup/google%20location/search/search_viewModel.dart';
import 'package:stacked/stacked.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBatHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => SearchViewmodel(),
      builder: (context, viewModel, child) {
        return SafeArea(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Column(
              children: [
                SizedBox(height: appBatHeight),
                Center(
                  child: CommonWidgets().InputChange(
                      icon: "",
                      height: height,
                      width: width,
                      fun: (value) {
                        viewModel.placeSuggestion(value!);
                      },
                      controller: viewModel.search,
                      hintText: "Search",
                      keyboardType: TextInputType.name,
                      verticalPadding: 10),
                ),
                Container(
                  height: height * 0.35,
                  width: width,
                  margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...List.generate(
                          viewModel.listOfLocation.length,
                          (index) {
                            return Container(
                              decoration: BoxDecoration(
                                  color: Colors.white60,
                                  borderRadius: BorderRadius.circular(12)),
                              margin: const EdgeInsets.only(top: 2),
                              child: ListTile(
                                onTap: () {
                                  viewModel.getLatLngFromAddress(
                                      context,
                                      viewModel.listOfLocation[index]
                                          ['description']);
                                },
                                leading: Container(
                                  height: height * 0.04,
                                  width: height * 0.04,
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      shape: BoxShape.circle),
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: SvgPicture.asset(
                                        "assets/svg/search_decorator.svg"),
                                  ),
                                ),
                                title: Text(
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    viewModel.listOfLocation[index]
                                        ['description']),
                                subtitle: Text(
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    viewModel.listOfLocation[index]![
                                            'structured_formatting']
                                            ['secondary_text']
                                        .toString()),
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
