// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicWanIpsecTunnelIpsecTunnelHealthCheckTarget({
  /// The effective health check target. If 'saved' is empty, then this field will be populated with the calculated default value on GET requests. Ignored in POST, PUT, and PATCH requests.
  required final pulumi.Input<String> effective,

  /// The saved health check target. Setting the value to the empty string indicates that the calculated default value will be used.
  required final pulumi.Input<String> saved,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'effective': effective, 'saved': saved};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effective: pulumi.decodeInput(map['effective'], pulumi.decodeString),
      saved: pulumi.decodeInput(map['saved'], pulumi.decodeString),
    );
  }
}
