// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceCustomProfilesResultServiceModeV2({
  /// The mode to run the WARP client under.
  required final pulumi.Input<String> mode,

  /// The port number when used with proxy mode.
  required final pulumi.Input<double> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeNumber),
    );
  }
}
