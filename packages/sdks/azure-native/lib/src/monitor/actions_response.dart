// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Actions to invoke when the alert fires.
class const ActionsResponse({
  /// Action Group resource Ids to invoke when the alert fires.
  final pulumi.Input<List<String>?>? actionGroups,

  /// The properties of an action properties.
  final pulumi.Input<Map<String, String>?>? actionProperties,

  /// The properties of an alert payload.
  final pulumi.Input<Map<String, String>?>? customProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroups': ?actionGroups,
      'actionProperties': ?actionProperties,
      'customProperties': ?customProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroups: pulumi.decodeOptionalInput(
        map['actionGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      actionProperties: pulumi.decodeOptionalInput(
        map['actionProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
