// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Credit breakdown item representing a milestone, line-item, or no-charge service
class const CreditPolicies({
  /// Expiration policy of the Credit
  final pulumi.Input<dynamic>? expiration,

  /// Redemption policy of the Credit
  final pulumi.Input<dynamic>? redemption,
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
        (value) => value,
      ),
      redemption: pulumi.decodeOptionalInput(
        map['redemption'],
        (value) => value,
      ),
    );
  }
}
