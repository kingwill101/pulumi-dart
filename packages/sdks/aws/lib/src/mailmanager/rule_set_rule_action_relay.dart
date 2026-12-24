// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionRelay({
  /// Policy applied when the action fails.
  final pulumi.Input<String?>? actionFailurePolicy,

  /// Whether to preserve or replace the original MAIL FROM address.
  final pulumi.Input<String?>? mailFrom,

  /// Identifier of the relay resource.
  required final pulumi.Input<String> relay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionFailurePolicy': ?actionFailurePolicy,
      'mailFrom': ?mailFrom,
      'relay': relay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionFailurePolicy: pulumi.decodeOptionalInput(
        map['actionFailurePolicy'],
        pulumi.decodeString,
      ),
      mailFrom: pulumi.decodeOptionalInput(
        map['mailFrom'],
        pulumi.decodeString,
      ),
      relay: pulumi.decodeInput(map['relay'], pulumi.decodeString),
    );
  }
}
