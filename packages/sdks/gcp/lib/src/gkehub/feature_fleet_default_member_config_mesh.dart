// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureFleetDefaultMemberConfigMesh({
  /// Whether to automatically manage Service Mesh
  /// Possible values are: `MANAGEMENT_UNSPECIFIED`, `MANAGEMENT_AUTOMATIC`, `MANAGEMENT_MANUAL`.
  required final pulumi.Input<String> management,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'management': management};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      management: pulumi.decodeInput(map['management'], pulumi.decodeString),
    );
  }
}
