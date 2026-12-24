// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotificationChannelFilters({
  /// Events to receive notifications for. Valid values are `NEW_INSIGHT`, `CLOSED_INSIGHT`, `NEW_ASSOCIATION`, `SEVERITY_UPGRADED`, and `NEW_RECOMMENDATION`.
  final pulumi.Input<List<String>?>? messageTypes,

  /// Severity levels to receive notifications for. Valid values are `LOW`, `MEDIUM`, and `HIGH`.
  final pulumi.Input<List<String>?>? severities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageTypes': ?messageTypes,
      'severities': ?severities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageTypes: pulumi.decodeOptionalInput(
        map['messageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severities: pulumi.decodeOptionalInput(
        map['severities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
