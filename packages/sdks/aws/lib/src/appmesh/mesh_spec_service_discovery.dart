// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MeshSpecServiceDiscovery({
  /// IP version to use to control traffic within the mesh. Valid values are `IPv6_PREFERRED`, `IPv4_PREFERRED`, `IPv4_ONLY`, and `IPv6_ONLY`.
  final pulumi.Input<String?>? ipPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipPreference': ?ipPreference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipPreference: pulumi.decodeOptionalInput(
        map['ipPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
