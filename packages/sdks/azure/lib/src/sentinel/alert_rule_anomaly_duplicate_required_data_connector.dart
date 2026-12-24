// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleAnomalyDuplicateRequiredDataConnector({
  /// The ID of the required Data Connector.
  final pulumi.Input<String?>? connectorId,

  /// A list of data types of the required Data Connector.
  final pulumi.Input<List<String>?>? dataTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorId': ?connectorId,
      'dataTypes': ?dataTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorId: pulumi.decodeOptionalInput(
        map['connectorId'],
        pulumi.decodeString,
      ),
      dataTypes: pulumi.decodeOptionalInput(
        map['dataTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
