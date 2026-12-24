// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RiskConfigurationAccountTakeoverRiskConfigurationActionsMediumAction({
  required final pulumi.Input<String> eventAction,

  /// Whether to send a notification.
  required final pulumi.Input<bool> notify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eventAction': eventAction, 'notify': notify};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventAction: pulumi.decodeInput(map['eventAction'], pulumi.decodeString),
      notify: pulumi.decodeInput(map['notify'], pulumi.decodeBool),
    );
  }
}
