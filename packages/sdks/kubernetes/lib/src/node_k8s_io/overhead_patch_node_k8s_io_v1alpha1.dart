// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Overhead structure represents the resource overhead associated with running a pod.
class const OverheadPatchNodeK8sIoV1alpha1({
  /// PodFixed represents the fixed resource overhead associated with running a pod.
  final pulumi.Input<Map<String, String>?>? podFixed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'podFixed': ?podFixed};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podFixed: pulumi.decodeOptionalInput(
        map['podFixed'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
