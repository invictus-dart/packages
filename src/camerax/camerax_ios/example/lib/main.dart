import 'dart:async';
import 'dart:developer';

import 'package:clover/clover.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:logging/logging.dart';

import 'view_models.dart';
import 'views.dart';

final routeObserver = RouteObserver<ModalRoute>();

Logger get _logger => Logger.root;

void main() {
  _logger.onRecord.listen((event) {
    log(
      event.message,
      time: event.time,
      sequenceNumber: event.sequenceNumber,
      level: event.level.value,
      name: event.loggerName,
      zone: event.zone,
      error: event.error,
      stackTrace: event.stackTrace,
    );
  });
  runZonedGuarded(
    () {
      const app = MyApp();
      runApp(app);
    },
    (error, stack) {
      _logger.shout(error, stack);
    },
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter routerConfig;

  @override
  void initState() {
    super.initState();
    routerConfig = GoRouter(
      observers: [routeObserver],
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) {
            return ViewModelBinding(
              viewBuilder: () => const HomeView(),
              viewModelBuilder: () => HomeViewModel(),
            );
          },
          routes: [
            GoRoute(
              path: 'viewer',
              builder: (context, state) {
                final filePath = state.uri.queryParameters['uri'];
                if (filePath == null) {
                  throw ArgumentError.notNull('uri');
                }
                final uri = Uri.file(filePath);
                return ViewModelBinding(
                  viewBuilder: () => InteractiveView(),
                  viewModelBuilder: () => InteractiveViewModel(uri),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoApp.router(routerConfig: routerConfig);
  }

  @override
  void dispose() {
    routerConfig.dispose();
    super.dispose();
  }
}
