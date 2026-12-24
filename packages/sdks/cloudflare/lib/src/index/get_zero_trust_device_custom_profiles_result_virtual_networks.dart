// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceCustomProfilesResultVirtualNetworks({
  /// List of virtual network IDs the device is allowed to access. When virtualNetworks is set, at least one entry is required.
  required final pulumi.Input<List<String>> alloweds,

  /// The default virtual network ID. Must be included in the `allowed` list.
  required final pulumi.Input<String> default_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alloweds': alloweds, 'default': default_};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alloweds: pulumi.decodeInput(
        map['alloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      default_: pulumi.decodeInput(map['default'], pulumi.decodeString),
    );
  }
}
