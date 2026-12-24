// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureMembershipMesh({
  /// **DEPRECATED** Whether to automatically manage Service Mesh control planes. Possible values: CONTROL_PLANE_MANAGEMENT_UNSPECIFIED, AUTOMATIC, MANUAL
  final pulumi.Input<String?>? controlPlane,

  /// Whether to automatically manage Service Mesh. Can either be `MANAGEMENT_AUTOMATIC` or `MANAGEMENT_MANUAL`.
  final pulumi.Input<String?>? management,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlane': ?controlPlane,
      'management': ?management,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlane: pulumi.decodeOptionalInput(
        map['controlPlane'],
        pulumi.decodeString,
      ),
      management: pulumi.decodeOptionalInput(
        map['management'],
        pulumi.decodeString,
      ),
    );
  }
}
