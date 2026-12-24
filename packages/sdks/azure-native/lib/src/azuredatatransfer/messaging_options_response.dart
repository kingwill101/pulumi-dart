// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The option associated with messaging flows.
class const MessagingOptionsResponse({
  /// Billing tier for this messaging flow
  final pulumi.Input<String?>? billingTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'billingTier': ?billingTier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingTier: pulumi.decodeOptionalInput(
        map['billingTier'],
        pulumi.decodeString,
      ),
    );
  }
}
