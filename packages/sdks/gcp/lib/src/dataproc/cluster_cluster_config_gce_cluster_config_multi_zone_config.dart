// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigGceClusterConfigMultiZoneConfig({
  /// The distribution shape of the nodes in the multi-zonal cluster. Valid values are `"ANY"`.
  ///
  /// - - -
  required final pulumi.Input<String> targetShape,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetShape': targetShape};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetShape: pulumi.decodeInput(map['targetShape'], pulumi.decodeString),
    );
  }
}
