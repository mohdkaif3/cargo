

import 'package:cargo/pages/describe_shipment_page.dart';
import 'package:cargo/pages/glass_login_page.dart';
import 'package:cargo/pages/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cargo/pages/describe_shipment_page.dart';

import '../pages/home_page.dart';
import '../pages/shippo_rates_page.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => GlassLoginPage(),
    ),
    GoRoute(
      path: '/describe',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        if (extra == null) return const SizedBox.shrink();
        return DescribeShipmentPage(
          fromAddress: extra['fromAddress'],
          toAddress: extra['toAddress'],
        );
      },
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => HomePage(),
    ),
    GoRoute(
      path: '/sign_up',
      builder: (context, state) => SignupPage(),
    ),
    GoRoute(
      path: '/shippo_rates',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        if (extra == null) return const SizedBox.shrink();
        return ShippoRatesPage(
          fromAddress: Map<String, String>.from(extra['fromAddress']),
          toAddress: Map<String, String>.from(extra['toAddress']),
          parcel: Map<String, String>.from(extra['parcel']),
        );
      },
    ),
  ],
);
