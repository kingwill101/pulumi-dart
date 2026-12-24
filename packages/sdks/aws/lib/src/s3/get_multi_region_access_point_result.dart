// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_multi_region_access_point_public_access_block.dart';
import 'get_multi_region_access_point_region.dart';

/// Result data returned by getMultiRegionAccessPoint.
class const GetMultiRegionAccessPointResult({
  final String? accountId,

  /// Alias for the Multi-Region Access Point.
  final String? alias,

  /// ARN of the Multi-Region Access Point.
  final String? arn,

  /// Timestamp when the resource has been created.
  final String? createdAt,

  /// DNS domain name of the S3 Multi-Region Access Point in the format _`alias`_.accesspoint.s3-global.amazonaws.com. For more information, see the documentation on [Multi-Region Access Point Requests](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MultiRegionAccessPointRequests.html).
  final String? domainName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Public Access Block of the Multi-Region Access Point. Detailed below.
  final List<GetMultiRegionAccessPointPublicAccessBlock>? publicAccessBlocks,

  /// Name of the region.
  final String? region,

  /// Collection of the regions and buckets associated with the Multi-Region Access Point.
  final List<GetMultiRegionAccessPointRegion>? regions,

  /// Current status of the Multi-Region Access Point.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'alias': ?alias,
      'arn': ?arn,
      'createdAt': ?createdAt,
      'domainName': ?domainName,
      'id': ?id,
      'name': ?name,
      'publicAccessBlocks': ?switch (publicAccessBlocks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMultiRegionAccessPointPublicAccessBlock,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'regions': ?switch (regions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMultiRegionAccessPointRegion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicAccessBlocks: pulumi.decodeOptional(
        map['publicAccessBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMultiRegionAccessPointPublicAccessBlock.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMultiRegionAccessPointRegion.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
