import 'dart:ui';
import 'package:flutter/material.dart';
import '../../widgets/widgets.dart';
import '../../views.dart';

class MyHomePage extends PageBase {
  const MyHomePage({super.key, super.placeholder, super.title});

  @override BindingsBase createBindableViewState() => _MyHomePageState();
}

class _MyHomePageState
  extends PageStateBase<MyHomePageViewModel>
  implements MyHomePageBindings
{
  //MyHomePage({super.key, super.title});
  _MyHomePageState() { waitToBeBuildThen(() => outerContext = context); }
  /// binding set for MyHomePage
  @override bool get menuIsBusy => vm.menuIsBusy;
  @override set menuIsBusy (bool v) => vm.menuIsBusy = v;
  @override int get counter => vm.counter;
  @override set counter (int v) => vm.counter = v;
  @override int get selectedMenuItemIndex => vm.selectedMenuItemIndex;
  @override set selectedMenuItemIndex (int v) => vm.selectedMenuItemIndex = v;
  @override int get openPageResult => vm.listViewPageResult;
  @override List get menuItems => vm.menuItems;
  @override void openPageFromMenu() => vm.openPageFromMenuCommand.go(_onMenuWasOpened);
  @override void openListViewPage() { menuIsOpened = true;
    vm.openListViewPageCommand.go(_onMenuWasOpened);
  }
  @override void setGoHomeAction() => vm.goHomeAction = _insertMainWidgetBody;

  late BuildContext outerContext;
  late Widget mainWidgetBody;

  bool menuIsOpened = false;

  Widget Function() get getMainWidgetBody => () => mainWidgetBody;

  @override Widget Function()? get content => _buildContent;

  void _onMenuWasOpened() {
    if (menuIsOpened) { setState(() => menuIsOpened = false); }
    if (menuIsBusy) { menuIsBusy = false; }

    startViewSession(widget);
  }

  void _handleMenuSelection(BuildContext context, int menuItemIndex) {
    outerContext = context;
    selectedMenuItemIndex = menuItemIndex;
    setGoHomeAction();
    openPageFromMenu();
  }

  void _insertMainWidgetBody() {
    final mainWidgetBodyBuilder = Nesting(runtimeType, getMainWidgetBody);
    subs.reinsert(mainWidgetBodyBuilder);

    waitToBeBuildThen(() {
      if (Scaffold.of(outerContext).isDrawerOpen) {
        Scaffold.of(outerContext).closeDrawer();
      }
    });
    _onMenuWasOpened();
  }

  void _addMainWidgetBody() {
    final mainWidgetBodyBuilder = Nesting(runtimeType, getMainWidgetBody);
    if (!subs.contains(mainWidgetBodyBuilder)) {
      subs.insert(0, mainWidgetBodyBuilder);
    }
  }

  Widget _buildContent() {
    var bar =  AppBar(key: Key("bar"),
      backgroundColor: Colors.lightGreenAccent,
      title: Text(widget.title ?? ''),
    );
    var text = RichText(key: Key("text"),
      text: TextSpan(
      children: [
        TextSpan(text: "You have pushed the button this many times\n", style: TextStyle(color: Colors.deepOrange)),
        TextSpan(text: "You have pushed the button this many fucks\n", style: TextStyle(color: Colors.deepPurple)),
        TextSpan(text: "Result from the ListView page: $openPageResult\n", style: TextStyle(color: Colors.teal, fontStyle: FontStyle.italic))
      ]),
    );
    var businessText = Text( key: Key("businessText"),
      '$counter',
      style: Theme.of(context).textTheme.headlineMedium,
      textDirection: TextDirection.ltr,
    );
    var businessKeys = (b1: Key("businessButton"), b2: Key("anotherBusinessButton"));
    var businessButton = FloatingActionButton( key: businessKeys.b1,
      onPressed: onPressed(() => counter++),
      heroTag: "${businessKeys.b1}hero",
      tooltip: 'Open page',
      child: const Icon(Icons.add)
    );
    var anotherBusinessButton = FloatingActionButton( key: businessKeys.b2,
      onPressed: onPressed(openListViewPage),
      heroTag: "${businessKeys.b2}hero",
      tooltip: 'Increment',
      child: const Icon(Icons.swipe_left)
    );

    var mainColumn = Column(key: Key("mainColumn"),
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        text,
        businessText,
      ],
    );
    var businessRow = Row(key: Key("businessRow"),
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 15,
      children: <Widget>[
        businessButton,
        anotherBusinessButton,
      ],
    );

    topListItem(BuildContext xcontext) => Padding(key: Key("topListItem"),
      padding:EdgeInsets.all(10),
        child: TextButton.icon(key: Key("drawerHeaderButton"),
          iconAlignment: IconAlignment.start,
          label: Text(" Menu ", 
            selectionColor: Colors.grey,
            style: TextStyle(fontSize: 20,
              fontWeight: FontWeight.bold),
          ),
          icon: Icon(Icons.storefront_sharp),
          clipBehavior: Clip.antiAlias,
          onPressed: onPressed(() => _handleMenuSelection(xcontext, 0)),
        )
      );
    menuItemBuilder(int index, BuildContext xcontext) 
    {
      return index != 0 ?
      ListTile(key: Key("mItem$index"),
        textColor: index != selectedMenuItemIndex ?
          Colors.black54 : Colors.purple,
        tileColor: Colors.transparent,
        selectedTileColor: Colors.pink,
        onTap: onPressed(() => _handleMenuSelection(xcontext, index)),
        title: Text('${menuItems[index]}',
          selectionColor: index == selectedMenuItemIndex ?
          Colors.red : Colors.redAccent)
      )
      : topListItem(xcontext);
    }
    
    menuList(BuildContext xcontext) {
      outerContext = xcontext;
      return ListView.builder(
        itemBuilder: (context, index) => menuItemBuilder(index, xcontext),
        itemCount: menuItems.length,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        padding: EdgeInsets.symmetric(vertical: 5),
      );
    }

    var menuContainer = Builder(builder: (innerContext) => Container(key: Key("menuContainer"),
      alignment: Alignment(0, 0),
      margin: EdgeInsets.zero,
      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 5),
      child: menuList(innerContext),
    ));
    var drawer = Drawer(key: Key("drawer"),
      backgroundColor: const Color.fromARGB(255, 206, 241, 252),
      shape: Border.all(color: Colors.black38),
      width: MediaQuery.of(context).size.width * 0.4,
      child: menuContainer
    );
    var pointerWidget = DisableableWidget(absorbing: menuIsBusy, contents: drawer);

    mainWidgetBody = Center(key: Key("mainWidgetBody"), child: mainColumn);
    _addMainWidgetBody();

    var mainFilteredWidgetBody = ImageFiltered(key: Key("mainFilteredWidgetBody"),
      imageFilter: ImageFilter.blur(sigmaX: 3, sigmaY: 3, tileMode: TileMode.clamp),
      enabled: menuIsOpened,
      child: subs.first?.call()
    );
    var businessContainer = Container(key: Key("businessContainer"),
      alignment: Alignment.bottomCenter,
      margin: EdgeInsets.zero,
      child: businessRow
    );
    var businessFilteredWidgetBody = ImageFiltered(key: Key("businessFilteredWidgetBody"),
      imageFilter: ImageFilter.blur(sigmaX: 2, sigmaY: 2, tileMode: TileMode.clamp),
      enabled: menuIsOpened,
      child: businessContainer
    );
    var mainWidget = Scaffold(key: Key("mainWidget"),
      appBar: bar,
      drawer: pointerWidget,
      onDrawerChanged: (isOpened) {
        setState(() {
          menuIsOpened = isOpened;
        });
      },
      body: mainFilteredWidgetBody,
      floatingActionButton: businessFilteredWidgetBody,
    );
    return mainWidget;
  }
}