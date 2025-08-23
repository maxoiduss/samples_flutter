import 'package:flutter/material.dart';
import '/views/views.dart';

class AboutPage
  extends PageStatelessBase<AboutPageViewModel>
  implements AboutPageBindings
{
  AboutPage({super.key, super.placeholder});
  /// binding set for AboutPage
  @override String get title => vm.title;
  @override String get message1 => vm.message1;
  @override String get message2 => vm.message2;
  @override String get message3 => vm.message3;
  @override String get sendButtText => vm.sendButtText;
  @override void titlePressed() => vm.titlePressed.go();

  final scaffoldKey = GlobalKey<ScaffoldState>();
    
  @override Widget Function()? get content => _buildContent;

  Widget _buildContent() {
    final BuildContext context = this.context!;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          top: true,
          bottom: true,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: AlignmentDirectional(0, 0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0, 0),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            width: 200,
                            height: 100,
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(8)
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(0, 0),
                              child: Padding(
                                padding: EdgeInsets.all(4),
                                child: TextButton(
                                  onPressed: onPressed(titlePressed),
                                  onLongPress: onPressed(() => vm.changedTitleText = !vm.changedTitleText),
                                  child: Text(title,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyLarge
                                  )
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 0,
                            child: Align(
                              heightFactor: 1.2,
                              widthFactor: 0.8,
                              alignment: AlignmentDirectional(0, 0),
                              child: Builder(builder: (innercontext) =>
                                Padding(
                                  padding: EdgeInsets.all(6),
                                  child: Container(
                                    padding: EdgeInsets.all(10),
                                    child: Stack(
                                      key: ValueKey('AboutColumnTest'),
                                      alignment: AlignmentDirectional(0, 0),
                                      children: [
                                        Align(
                                          alignment: AlignmentDirectional(0, 0),
                                          child: Padding(
                                            padding: EdgeInsets.all(10),
                                            child: Card(
                                              clipBehavior: Clip.antiAliasWithSaveLayer,
                                              color: Color(0xFFD3D9E1),
                                              elevation: 0,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10)),
                                              child: Align(
                                                alignment: AlignmentDirectional(0, 0),
                                                child: Container(
                                                  width: double.infinity,
                                                  child: Stack(
                                                    alignment: AlignmentDirectional(0, 0),
                                                    children: [
                                                      Align(
                                                        alignment: AlignmentDirectional(0, 0),
                                                        child: Column(
                                                          spacing: 16,
                                                          mainAxisSize: MainAxisSize.max,
                                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                          children: [
                                                            Card(
                                                              clipBehavior: Clip.antiAliasWithSaveLayer,
                                                              color: Color(0x9FD4C1C1),
                                                              elevation: 10,
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.circular(10),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsets.all(12),
                                                                child: Text(message1,
                                                                  textAlign: TextAlign.center,
                                                                  style: Theme.of(context).textTheme.titleLarge,
                                                                ),
                                                              ),
                                                            ),
                                                            Card(
                                                              clipBehavior: Clip.antiAliasWithSaveLayer,
                                                              color: Color(0x9FD4C1C1),
                                                              elevation: 10,
                                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                              child: Padding(
                                                                padding: EdgeInsets.all(12),
                                                                child: Text(message2,
                                                                  textAlign: TextAlign.center,
                                                                  style: Theme.of(context).textTheme.titleLarge
                                                                ),
                                                              ),
                                                            ),
                                                            Card(
                                                              clipBehavior: Clip.antiAliasWithSaveLayer,
                                                              color: Color(0x9FD4C1C1),
                                                              elevation: 10,
                                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                              child: Padding(
                                                                padding: EdgeInsets.all(14),
                                                                child: Text(message3,
                                                                  textAlign: TextAlign.center,
                                                                  style: Theme.of(context).textTheme.titleMedium
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}