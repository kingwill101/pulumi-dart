// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouterBgpAdvertisedIpRange({
  /// User-specified description for the IP range.
  ///
  /// &lt;a name="nestedMd5AuthenticationKeys"&gt;&lt;/a&gt;The `md5AuthenticationKeys` block supports:
  final pulumi.Input<String?>? description,

  /// The IP range to advertise. The value must be a
  /// CIDR-formatted string.
  required final pulumi.Input<String> range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'range': range};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      range: pulumi.decodeInput(map['range'], pulumi.decodeString),
    );
  }
}
