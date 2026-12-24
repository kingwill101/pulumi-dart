// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerStatusAllInstancesConfigResponseComputeBeta({
  /// Current all-instances configuration revision. This value is in RFC3339 text format.
  required final pulumi.Input<String> currentRevision,

  /// A bit indicating whether this configuration has been applied to all managed instances in the group.
  required final pulumi.Input<bool> effective,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentRevision': currentRevision,
      'effective': effective,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentRevision: pulumi.decodeInput(
        map['currentRevision'],
        pulumi.decodeString,
      ),
      effective: pulumi.decodeInput(map['effective'], pulumi.decodeBool),
    );
  }
}
