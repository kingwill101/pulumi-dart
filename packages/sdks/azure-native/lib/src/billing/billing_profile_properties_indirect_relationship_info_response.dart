// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies the billing profile that is linked to another billing profile in indirect purchase motion.
class const BillingProfilePropertiesIndirectRelationshipInfoResponse({
  /// The billing account name of the partner or the customer for an indirect motion.
  final pulumi.Input<String?>? billingAccountName,

  /// The billing profile name of the partner or the customer for an indirect motion.
  final pulumi.Input<String?>? billingProfileName,

  /// The display name of the partner or customer for an indirect motion.
  final pulumi.Input<String?>? displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': ?billingAccountName,
      'billingProfileName': ?billingProfileName,
      'displayName': ?displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeOptionalInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      billingProfileName: pulumi.decodeOptionalInput(
        map['billingProfileName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
    );
  }
}
