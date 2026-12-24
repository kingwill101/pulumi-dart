// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFloatingIp.
class const GetFloatingIpResult({
  /// The Droplet id that the floating IP has been assigned to.
  final int? dropletId,

  /// The uniform resource name of the floating IP.
  final String? floatingIpUrn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipAddress,

  /// The region that the floating IP is reserved to.
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'floatingIpUrn': ?floatingIpUrn,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptional(map['dropletId'], pulumi.decodeInt),
      floatingIpUrn: pulumi.decodeOptional(
        map['floatingIpUrn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
