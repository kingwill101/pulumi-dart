// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getControls.
class const GetControlsResult({
  /// List of all the ARNs for the controls applied to the `targetIdentifier`.
  final List<String>? enabledControls,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? targetIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledControls': ?enabledControls,
      'id': ?id,
      'region': ?region,
      'targetIdentifier': ?targetIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledControls: pulumi.decodeOptional(
        map['enabledControls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      targetIdentifier: pulumi.decodeOptional(
        map['targetIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
