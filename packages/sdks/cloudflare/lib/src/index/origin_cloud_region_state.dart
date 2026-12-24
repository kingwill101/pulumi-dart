// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OriginCloudRegion resources.
class const OriginCloudRegionState({
  /// Time this mapping was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Origin IP address (IPv4 or IPv6). For the single PUT endpoint (`PUT /origin/cloud_regions/{origin_ip}`), this field must match the path parameter or the request will be rejected with a 400 error. For the batch PUT endpoint, this field identifies which mapping to upsert.
  final pulumi.Input<String?>? originIp,

  /// Cloud vendor region identifier. Must be a valid region for the specified vendor as returned by the supportedRegions endpoint.
  final pulumi.Input<String?>? region,

  /// Cloud vendor hosting the origin. Must be one of the supported vendors.
  /// Available values: "aws", "azure", "gcp", "oci".
  final pulumi.Input<String?>? vendor,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modifiedOn': ?modifiedOn,
      'originIp': ?originIp,
      'region': ?region,
      'vendor': ?vendor,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      originIp: pulumi.decodeOptionalInput(
        map['originIp'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
