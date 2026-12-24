// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_query_log_config_filter.dart';

/// Result data returned by getQueryLogConfig.
class const GetQueryLogConfigResult({
  /// Computed ARN of the Route53 Resolver Query Logging Configuration.
  final String? arn,

  /// The ARN of the resource that you want Resolver to send query logs: an Amazon S3 bucket, a CloudWatch Logs log group or a Kinesis Data Firehose delivery stream.
  final String? destinationArn,
  final List<GetQueryLogConfigFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the query logging configuration.
  final String? name,

  /// The AWS account ID for the account that created the query logging configuration.
  final String? ownerId,
  final String? region,
  final String? resolverQueryLogConfigId,

  /// An indication of whether the query logging configuration is shared with other AWS accounts or was shared with the current account by another AWS account.
  final String? shareStatus,

  /// Map of tags to assign to the service.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'destinationArn': ?destinationArn,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetQueryLogConfigFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'ownerId': ?ownerId,
      'region': ?region,
      'resolverQueryLogConfigId': ?resolverQueryLogConfigId,
      'shareStatus': ?shareStatus,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      destinationArn: pulumi.decodeOptional(
        map['destinationArn'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetQueryLogConfigFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resolverQueryLogConfigId: pulumi.decodeOptional(
        map['resolverQueryLogConfigId'],
        pulumi.decodeString,
      ),
      shareStatus: pulumi.decodeOptional(
        map['shareStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
