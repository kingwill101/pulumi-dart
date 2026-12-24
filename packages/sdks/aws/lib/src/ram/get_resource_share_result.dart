// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_share_filter.dart';

/// Result data returned by getResourceShare.
class const GetResourceShareResult({
  /// ARN of the resource share.
  final String? arn,
  final List<GetResourceShareFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// ID of the AWS account that owns the resource share.
  final String? owningAccountId,
  final String? region,

  /// List of resource ARNs associated with the resource share.
  final List<String>? resourceArns,
  final String? resourceOwner,
  final String? resourceShareStatus,

  /// Status of the resource share.
  final String? status,

  /// Tags attached to the resource share.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetResourceShareFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'name': ?name,
      'owningAccountId': ?owningAccountId,
      'region': ?region,
      'resourceArns': ?resourceArns,
      'resourceOwner': ?resourceOwner,
      'resourceShareStatus': ?resourceShareStatus,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetResourceShareFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owningAccountId: pulumi.decodeOptional(
        map['owningAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceArns: pulumi.decodeOptional(
        map['resourceArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceOwner: pulumi.decodeOptional(
        map['resourceOwner'],
        pulumi.decodeString,
      ),
      resourceShareStatus: pulumi.decodeOptional(
        map['resourceShareStatus'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
