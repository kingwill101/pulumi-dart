// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAsset.
class const GetAssetResult({
  final String? arn,
  final String? assetId,

  /// Type of the asset.
  final String? assetType,

  /// Host ID of the Dedicated Hosts on the asset, if a Dedicated Host is provisioned.
  final String? hostId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Instance families supported by the asset.
  final List<String>? instanceFamilies,

  /// Position of an asset in a rack measured in rack units.
  final int? rackElevation,

  /// Rack ID of the asset.
  final String? rackId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assetId': ?assetId,
      'assetType': ?assetType,
      'hostId': ?hostId,
      'id': ?id,
      'instanceFamilies': ?instanceFamilies,
      'rackElevation': ?rackElevation,
      'rackId': ?rackId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      assetId: pulumi.decodeOptional(map['assetId'], pulumi.decodeString),
      assetType: pulumi.decodeOptional(map['assetType'], pulumi.decodeString),
      hostId: pulumi.decodeOptional(map['hostId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceFamilies: pulumi.decodeOptional(
        map['instanceFamilies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rackElevation: pulumi.decodeOptional(
        map['rackElevation'],
        pulumi.decodeInt,
      ),
      rackId: pulumi.decodeOptional(map['rackId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
