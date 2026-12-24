// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FloatingIp resources.
class const FloatingIpState({
  /// The ID of Droplet that the Floating IP will be assigned to.
  final pulumi.Input<int?>? dropletId,

  /// The uniform resource name of the floating ip
  final pulumi.Input<String?>? floatingIpUrn,

  /// The IP Address of the resource
  final pulumi.Input<String?>? ipAddress,

  /// The region that the Floating IP is reserved to.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'floatingIpUrn': ?floatingIpUrn,
      'ipAddress': ?ipAddress,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptionalInput(map['dropletId'], pulumi.decodeInt),
      floatingIpUrn: pulumi.decodeOptionalInput(
        map['floatingIpUrn'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
