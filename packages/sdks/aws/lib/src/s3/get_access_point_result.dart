// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_point_public_access_block_configuration.dart';
import 'get_access_point_vpc_configuration.dart';

/// Result data returned by getAccessPoint.
class const GetAccessPointResult({
  final String? accountId,

  /// Access point alias.
  final String? alias,

  /// Access point ARN.
  final String? arn,

  /// Name of the bucket associated with the access point.
  final String? bucket,

  /// AWS account ID associated with the S3 bucket associated with the access point.
  final String? bucketAccountId,

  /// Unique identifier for the data source of the access point.
  final String? dataSourceId,

  /// Type of the data source that the access point is attached to.
  final String? dataSourceType,

  /// VPC endpoint for the access point.
  final Map<String, String>? endpoints,
  final String? name,

  /// Whether the access point allows access from the public Internet.
  final String? networkOrigin,

  /// `PublicAccessBlock` configuration for the access point.
  final List<GetAccessPointPublicAccessBlockConfiguration>?
  publicAccessBlockConfigurations,
  final String? region,

  /// Tags assigned to the access point.
  final Map<String, String>? tags,

  /// VPC configuration for the access point.
  final List<GetAccessPointVpcConfiguration>? vpcConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'alias': ?alias,
      'arn': ?arn,
      'bucket': ?bucket,
      'bucketAccountId': ?bucketAccountId,
      'dataSourceId': ?dataSourceId,
      'dataSourceType': ?dataSourceType,
      'endpoints': ?endpoints,
      'name': ?name,
      'networkOrigin': ?networkOrigin,
      'publicAccessBlockConfigurations':
          ?switch (publicAccessBlockConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetAccessPointPublicAccessBlockConfiguration,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'region': ?region,
      'tags': ?tags,
      'vpcConfigurations': ?switch (vpcConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccessPointVpcConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      bucketAccountId: pulumi.decodeOptional(
        map['bucketAccountId'],
        pulumi.decodeString,
      ),
      dataSourceId: pulumi.decodeOptional(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      dataSourceType: pulumi.decodeOptional(
        map['dataSourceType'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkOrigin: pulumi.decodeOptional(
        map['networkOrigin'],
        pulumi.decodeString,
      ),
      publicAccessBlockConfigurations: pulumi.decodeOptional(
        map['publicAccessBlockConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccessPointPublicAccessBlockConfiguration.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfigurations: pulumi.decodeOptional(
        map['vpcConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccessPointVpcConfiguration.fromMap,
        ),
      ),
    );
  }
}
