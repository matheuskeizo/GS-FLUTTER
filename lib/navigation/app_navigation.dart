import 'package:flutter/material.dart';
import 'package:ionwatch/model/solar_event.dart';
import 'package:ionwatch/navigation/app_routes.dart';
import 'package:ionwatch/ui/screens/splash_screen.dart';
import 'package:ionwatch/ui/screens/intro_screen.dart';
import 'package:ionwatch/ui/screens/dashboard_screen.dart';
import 'package:ionwatch/ui/screens/events_screen.dart';
import 'package:ionwatch/ui/screens/regions_screen.dart';
import 'package:ionwatch/ui/screens/event_detail_screen.dart';
import 'package:ionwatch/ui/screens/alerts_screen.dart';

class AppNavigation {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (context) => SplashScreen(
            onFinish: () {
              Navigator.pushReplacementNamed(context, AppRoutes.intro);
            },
          ),
        );

      case AppRoutes.intro:
        return MaterialPageRoute(
          builder: (context) => IntroScreen(
            onStart: () {
              Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
            },
          ),
        );

      case AppRoutes.dashboard:
        return MaterialPageRoute(
          builder: (context) => DashboardScreen(
            onEventsClick: () {
              Navigator.pushNamed(context, AppRoutes.events);
            },
            onRegionsClick: () {
              Navigator.pushNamed(context, AppRoutes.regions);
            },
            onAlertsClick: () {
              Navigator.pushNamed(context, AppRoutes.alerts);
            },
          ),
        );

      case AppRoutes.events:
        return MaterialPageRoute(
          builder: (context) => EventsScreen(
            onEventClick: (event) {
              Navigator.pushNamed(
                context,
                AppRoutes.eventDetail,
                arguments: event,
              );
            },
          ),
        );

      case AppRoutes.regions:
        return MaterialPageRoute(builder: (context) => const RegionsScreen());

      case AppRoutes.eventDetail:
        final solarEvent = settings.arguments as SolarEvent?;
        return MaterialPageRoute(
          builder: (context) => EventDetailScreen(
            solarEvent: solarEvent,
            onBackClick: () {
              Navigator.pop(context);
            },
          ),
        );

      case AppRoutes.alerts:
        return MaterialPageRoute(builder: (context) => const AlertsScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Rota não encontrada'))),
        );
    }
  }
}
