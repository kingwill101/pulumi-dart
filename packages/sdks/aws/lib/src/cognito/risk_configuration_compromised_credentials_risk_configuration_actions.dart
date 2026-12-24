// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RiskConfigurationCompromisedCredentialsRiskConfigurationActions({
  /// The event action. Valid values are `BLOCK` or `NO_ACTION`.
  required final pulumi.Input<String> eventAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eventAction': eventAction};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventAction: pulumi.decodeInput(map['eventAction'], pulumi.decodeString),
    );
  }
}
