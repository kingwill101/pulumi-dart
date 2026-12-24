// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// security ml analytics settings data sources
class const SecurityMLAnalyticsSettingsDataSourceResponse({
  /// The connector id that provides the following data types
  final pulumi.Input<String?>? connectorId,

  /// The data types used by the security ml analytics settings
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
