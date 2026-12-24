// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReservedIp.
class const GetReservedIpResult({
  /// The Droplet id that the reserved IP has been assigned to.
  final int? dropletId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipAddress,

  /// The region that the reserved IP is reserved to.
  final String? region,

  /// The uniform resource name of the reserved IP.
  final String? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'region': ?region,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptional(map['dropletId'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
    );
  }
}
