// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_origin_cloud_region_origin_cloud_region_args_doc}
/// The set of arguments for OriginCloudRegion.
/// {@endtemplate}
/// {@macro pulumi_index_origin_cloud_region_origin_cloud_region_args_doc}
class const OriginCloudRegionArgs({
  /// Origin IP address (IPv4 or IPv6). For the single PUT endpoint (`PUT /origin/cloud_regions/{origin_ip}`), this field must match the path parameter or the request will be rejected with a 400 error. For the batch PUT endpoint, this field identifies which mapping to upsert.
  required final pulumi.Input<String> originIp,

  /// Cloud vendor region identifier. Must be a valid region for the specified vendor as returned by the supportedRegions endpoint.
  required final pulumi.Input<String> region,

  /// Cloud vendor hosting the origin. Must be one of the supported vendors.
  /// Available values: "aws", "azure", "gcp", "oci".
  required final pulumi.Input<String> vendor,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originIp': originIp,
      'region': region,
      'vendor': vendor,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originIp: pulumi.decodeInput(map['originIp'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      vendor: pulumi.decodeInput(map['vendor'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
