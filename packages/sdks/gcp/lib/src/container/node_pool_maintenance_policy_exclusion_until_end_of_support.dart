// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolMaintenancePolicyExclusionUntilEndOfSupport({
  /// When true, the node pool will not be automatically upgraded by GKE until the node pool version's end of support date.
  final pulumi.Input<bool?>? enabled,

  /// The time when the maintenance policy is no longer effective, i.e., the node pool version's end of support date.
  final pulumi.Input<String?>? endTime,

  /// The time when the maintenance policy is first created.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'endTime': ?endTime,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
