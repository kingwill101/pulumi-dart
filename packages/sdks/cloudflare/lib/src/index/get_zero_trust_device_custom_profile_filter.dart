// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceCustomProfileFilter({
  /// Filter profiles by client type. When omitted, only WARP profiles are returned.
  /// Available values: "warp", "browserExtension".
  required final pulumi.Input<String> profileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profileType': profileType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileType: pulumi.decodeInput(map['profileType'], pulumi.decodeString),
    );
  }
}
