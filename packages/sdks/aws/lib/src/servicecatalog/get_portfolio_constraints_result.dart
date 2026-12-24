// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_portfolio_constraints_detail.dart';

/// Result data returned by getPortfolioConstraints.
class const GetPortfolioConstraintsResult({
  final String? acceptLanguage,

  /// List of information about the constraints. See details below.
  final List<GetPortfolioConstraintsDetail>? details,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Identifier of the portfolio the product resides in. The constraint applies only to the instance of the product that lives within this portfolio.
  final String? portfolioId,

  /// Identifier of the product the constraint applies to. A constraint applies to a specific instance of a product within a certain portfolio.
  final String? productId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'details': ?switch (details) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPortfolioConstraintsDetail,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'portfolioId': ?portfolioId,
      'productId': ?productId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptional(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptional(
        map['details'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPortfolioConstraintsDetail.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      portfolioId: pulumi.decodeOptional(
        map['portfolioId'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeOptional(map['productId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
