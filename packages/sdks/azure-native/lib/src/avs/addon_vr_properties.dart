// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a vSphere Replication (VR) addon
class const AddonVrProperties({
  /// Addon type
  /// Expected value is 'VR'.
  required final pulumi.Input<String> addonType,

  /// The vSphere Replication Server (VRS) count
  required final pulumi.Input<int> vrsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addonType': addonType, 'vrsCount': vrsCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonType: pulumi.decodeInput(map['addonType'], pulumi.decodeString),
      vrsCount: pulumi.decodeInput(map['vrsCount'], pulumi.decodeInt),
    );
  }
}
