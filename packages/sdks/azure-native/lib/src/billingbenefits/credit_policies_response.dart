// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Credit breakdown item representing a milestone, line-item, or no-charge service
class const CreditPoliciesResponse({
  /// Expiration policy of the Credit
  final pulumi.Input<String?>? expiration,

  /// Redemption policy of the Credit
  final pulumi.Input<String?>? redemption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiration': ?expiration,
      'redemption': ?redemption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      redemption: pulumi.decodeOptionalInput(
        map['redemption'],
        pulumi.decodeString,
      ),
    );
  }
}
