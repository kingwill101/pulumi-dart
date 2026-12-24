// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterKubeApiServerConfigServiceNodePortRange({
  /// The maximum port number in the range. Valid range: `10260` to `32767`. Default is `32767`. Must be greater than or equal to `minPort`.
  final pulumi.Input<int?>? maxPort,

  /// The minimum port number in the range. Valid range: `10260` to `32767`. Default is `30000`.
  final pulumi.Input<int?>? minPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxPort': ?maxPort, 'minPort': ?minPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPort: pulumi.decodeOptionalInput(map['maxPort'], pulumi.decodeInt),
      minPort: pulumi.decodeOptionalInput(map['minPort'], pulumi.decodeInt),
    );
  }
}
