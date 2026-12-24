// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getArgoSmartRouting.
class const GetArgoSmartRoutingResult({
  /// Specifies if the setting is editable.
  final bool? editable,

  /// Specifies the zone associated with the API call.
  final String? id,

  /// Specifies the time when the setting was last modified.
  final String? modifiedOn,

  /// Specifies the enablement value of Argo Smart Routing.
  /// Available values: "on", "off".
  final String? value,

  /// Specifies the zone associated with the API call.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editable': ?editable,
      'id': ?id,
      'modifiedOn': ?modifiedOn,
      'value': ?value,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      editable: pulumi.decodeOptional(map['editable'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
