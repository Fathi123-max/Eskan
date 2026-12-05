/// Central route map for Eskan.
///
/// Kept explicit so the refreshed search affordance and any future deep links
/// can navigate to named pages instead of building routes ad hoc in multiple
/// places. Registering these routes does not change existing navigation.
library;

import 'package:flutter/material.dart';

import 'models/used/propertyModel.dart';
import 'views/screens/avancedSearchPage.dart';
import 'views/screens/homeView.dart';
import 'views/screens/propertyDetailScreen.dart';
import 'views/screens/search_results.dart';

/// Route names used by the app.
abstract final class RouteNames {
  /// Home / bottom-navigation shell.
  static const String home = '/';

  /// Advanced search entry point.
  static const String search = '/search';

  /// Search results after a query.
  static const String searchResults = '/search/results';

  /// Property detail for a single listing.
  static const String propertyDetail = '/property';
}

/// Builds a page for a named route.
///
/// Returns `null` for unknown routes so the navigator can fall back.
Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case RouteNames.home:
      return MaterialPageRoute<void>(
        builder: (_) => const Home(),
        settings: settings,
      );
    case RouteNames.search:
      return searchRoute();
    case RouteNames.propertyDetail:
      final arguments = settings.arguments;
      if (arguments is PropertyModel) {
        return propertyDetailRoute(arguments);
      }
      return null;
    default:
      return null;
  }
}

/// Builds the property detail route from a [PropertyModel].
MaterialPageRoute<void> propertyDetailRoute(PropertyModel property) {
  return MaterialPageRoute<void>(
    builder: (_) => PropertyDetailScreen(property: property),
  );
}

/// Convenience builders for the two search-related screens.
MaterialPageRoute<void> searchRoute() {
  return MaterialPageRoute<void>(builder: (_) => const PropertySearchPage());
}

/// Builds the results route for an already-resolved list of properties.
MaterialPageRoute<void> searchResultsRoute(List<PropertyModel> properties) {
  return MaterialPageRoute<void>(
    builder: (_) => SearchResultPage(propertyModelList: properties),
  );
}
