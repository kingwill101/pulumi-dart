// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOriginCloudRegion.
class const GetOriginCloudRegionResult({
  /// The ID of this resource.
  final String? id,

  /// Time this mapping was last modified.
  final String? modifiedOn,
  final String? originIp,

  /// Cloud vendor region identifier.
  final String? region,

  /// Cloud vendor hosting the origin.
  /// Available values: "aws", "azure", "gcp", "oci".
  final String? vendor,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'modifiedOn': ?modifiedOn,
      'originIp': ?originIp,
      'region': ?region,
      'vendor': ?vendor,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      originIp: pulumi.decodeOptional(map['originIp'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      vendor: pulumi.decodeOptional(map['vendor'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
