// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_get_portfolio_constraints_get_portfolio_constraints_args_doc}
/// Arguments for getPortfolioConstraints.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_get_portfolio_constraints_get_portfolio_constraints_args_doc}
class const GetPortfolioConstraintsArgs({
  /// Language code. Valid values: `en` (English), `jp` (Japanese), `zh` (Chinese). Default value is `en`.
  final pulumi.Input<String?>? acceptLanguage,

  /// Portfolio identifier.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> portfolioId,

  /// Product identifier.
  final pulumi.Input<String?>? productId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'portfolioId': portfolioId,
      'productId': ?productId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptionalInput(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      portfolioId: pulumi.decodeInput(map['portfolioId'], pulumi.decodeString),
      productId: pulumi.decodeOptionalInput(
        map['productId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
