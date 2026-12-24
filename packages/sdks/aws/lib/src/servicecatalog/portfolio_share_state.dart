// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PortfolioShare resources.
class const PortfolioShareState({
  /// Language code. Valid values: `en` (English), `jp` (Japanese), `zh` (Chinese). Default value is `en`.
  final pulumi.Input<String?>? acceptLanguage,

  /// Whether the shared portfolio is imported by the recipient account. If the recipient is organizational, the share is automatically imported, and the field is always set to true.
  final pulumi.Input<bool?>? accepted,

  /// Portfolio identifier.
  final pulumi.Input<String?>? portfolioId,

  /// Identifier of the principal with whom you will share the portfolio. Valid values AWS account IDs and ARNs of AWS Organizations and organizational units.
  final pulumi.Input<String?>? principalId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Enables or disables Principal sharing when creating the portfolio share. If this flag is not provided, principal sharing is disabled.
  final pulumi.Input<bool?>? sharePrincipals,

  /// Whether to enable sharing of `aws.servicecatalog.TagOption` resources when creating the portfolio share.
  final pulumi.Input<bool?>? shareTagOptions,

  /// Type of portfolio share. Valid values are `ACCOUNT` (an external account), `ORGANIZATION` (a share to every account in an organization), `ORGANIZATIONAL_UNIT`, `ORGANIZATION_MEMBER_ACCOUNT` (a share to an account in an organization).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,

  /// Whether to wait (up to the timeout) for the share to be accepted. Organizational shares are automatically accepted.
  final pulumi.Input<bool?>? waitForAcceptance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'accepted': ?accepted,
      'portfolioId': ?portfolioId,
      'principalId': ?principalId,
      'region': ?region,
      'sharePrincipals': ?sharePrincipals,
      'shareTagOptions': ?shareTagOptions,
      'type': ?type,
      'waitForAcceptance': ?waitForAcceptance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptionalInput(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      accepted: pulumi.decodeOptionalInput(map['accepted'], pulumi.decodeBool),
      portfolioId: pulumi.decodeOptionalInput(
        map['portfolioId'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharePrincipals: pulumi.decodeOptionalInput(
        map['sharePrincipals'],
        pulumi.decodeBool,
      ),
      shareTagOptions: pulumi.decodeOptionalInput(
        map['shareTagOptions'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      waitForAcceptance: pulumi.decodeOptionalInput(
        map['waitForAcceptance'],
        pulumi.decodeBool,
      ),
    );
  }
}
