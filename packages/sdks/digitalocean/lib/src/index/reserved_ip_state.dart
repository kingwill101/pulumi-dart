// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ReservedIp resources.
class const ReservedIpState({
  /// The ID of Droplet that the reserved IP will be assigned to.
  final pulumi.Input<int?>? dropletId,

  /// The IP Address of the resource
  final pulumi.Input<String?>? ipAddress,

  /// The region that the reserved IP is reserved to.
  final pulumi.Input<String?>? region,

  /// The uniform resource name of the reserved ip
  final pulumi.Input<String?>? reservedIpUrn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'ipAddress': ?ipAddress,
      'region': ?region,
      'reservedIpUrn': ?reservedIpUrn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptionalInput(map['dropletId'], pulumi.decodeInt),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservedIpUrn: pulumi.decodeOptionalInput(
        map['reservedIpUrn'],
        pulumi.decodeString,
      ),
    );
  }
}
