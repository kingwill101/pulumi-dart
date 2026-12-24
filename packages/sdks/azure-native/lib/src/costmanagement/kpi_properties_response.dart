// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Each KPI must contain a 'type' and 'enabled' key.
class const KpiPropertiesResponse({
  /// show the KPI in the UI?
  final pulumi.Input<bool?>? enabled,

  /// ID of resource related to metric (budget).
  final pulumi.Input<String?>? id,

  /// KPI type (Forecast, Budget).
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'id': ?id, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
