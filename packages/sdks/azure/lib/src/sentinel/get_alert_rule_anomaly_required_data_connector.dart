// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAlertRuleAnomalyRequiredDataConnector({
  /// The ID of the required Data Connector.
  required final pulumi.Input<String> connectorId,

  /// A list of data types of the required Data Connector.
  required final pulumi.Input<List<String>> dataTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorId': connectorId,
      'dataTypes': dataTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorId: pulumi.decodeInput(map['connectorId'], pulumi.decodeString),
      dataTypes: pulumi.decodeInput(
        map['dataTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
