// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the Connector.
class const ConnectorPropertiesResponse({
  /// unique id of the connector.
  required final pulumi.Input<String> connectorId,

  /// connector type
  required final pulumi.Input<String> connectorType,

  /// last run time stamp of this connector in UTC time zone
  required final pulumi.Input<String> lastRunTimeStamp,

  /// Resource provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// tenant id of this connector
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorId': connectorId,
      'connectorType': connectorType,
      'lastRunTimeStamp': lastRunTimeStamp,
      'provisioningState': provisioningState,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorId: pulumi.decodeInput(map['connectorId'], pulumi.decodeString),
      connectorType: pulumi.decodeInput(
        map['connectorType'],
        pulumi.decodeString,
      ),
      lastRunTimeStamp: pulumi.decodeInput(
        map['lastRunTimeStamp'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
