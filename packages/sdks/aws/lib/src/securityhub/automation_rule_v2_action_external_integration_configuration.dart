// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleV2ActionExternalIntegrationConfiguration({
  /// The ARN of the connector.
  required final pulumi.Input<String> connectorArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectorArn': connectorArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorArn: pulumi.decodeInput(
        map['connectorArn'],
        pulumi.decodeString,
      ),
    );
  }
}
