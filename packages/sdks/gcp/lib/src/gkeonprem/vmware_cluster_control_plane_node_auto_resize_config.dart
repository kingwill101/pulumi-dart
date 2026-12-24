// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareClusterControlPlaneNodeAutoResizeConfig({
  /// Whether to enable control plane node auto resizing.
  ///
  /// &lt;a name="nestedControlPlaneNodeVsphereConfig"&gt;&lt;/a&gt;The `vsphereConfig` block contains:
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
