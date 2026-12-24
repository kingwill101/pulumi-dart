// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStateMachineVersions.
class const GetStateMachineVersionsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? statemachineArn,

  /// ARN List identifying the statemachine versions.
  final List<String>? statemachineVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'region': ?region,
      'statemachineArn': ?statemachineArn,
      'statemachineVersions': ?statemachineVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      statemachineArn: pulumi.decodeOptional(
        map['statemachineArn'],
        pulumi.decodeString,
      ),
      statemachineVersions: pulumi.decodeOptional(
        map['statemachineVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
