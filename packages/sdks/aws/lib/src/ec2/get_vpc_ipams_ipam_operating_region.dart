// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcIpamsIpamOperatingRegion({
  /// Name of the Region.
  required final pulumi.Input<String> regionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regionName': regionName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regionName: pulumi.decodeInput(map['regionName'], pulumi.decodeString),
    );
  }
}
