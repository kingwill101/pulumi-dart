// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Log Analytics configuration, must only be provided when destination is configured as 'log-analytics'
class const LogAnalyticsConfigurationResponse({
  /// Log analytics customer id
  final pulumi.Input<String?>? customerId,

  /// Boolean indicating whether to parse json string log into dynamic json columns
  final pulumi.Input<bool?>? dynamicJsonColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerId': ?customerId,
      'dynamicJsonColumns': ?dynamicJsonColumns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerId: pulumi.decodeOptionalInput(
        map['customerId'],
        pulumi.decodeString,
      ),
      dynamicJsonColumns: pulumi.decodeOptionalInput(
        map['dynamicJsonColumns'],
        pulumi.decodeBool,
      ),
    );
  }
}
