// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_rules_response.dart';
import 'tag_response.dart';

/// Definition of awsLightsailBucket
class const AwsLightsailBucketPropertiesResponse({
  /// Indicates whether the bundle that is currently applied to a bucket can be changed to another bundle. You can update a bucket's bundle only one time within a monthly AWS billing cycle.
  final pulumi.Input<bool?>? ableToUpdateBundle,

  /// An object that sets the public accessibility of objects in the specified bucket.
  final pulumi.Input<AccessRulesResponse?>? accessRules,

  /// Property bucketArn
  final pulumi.Input<String?>? bucketArn,

  /// The name for the bucket.
  final pulumi.Input<String?>? bucketName,

  /// The ID of the bundle to use for the bucket.
  final pulumi.Input<String?>? bundleId,

  /// Specifies whether to enable or disable versioning of objects in the bucket.
  final pulumi.Input<bool?>? objectVersioning,

  /// An array of strings to specify the AWS account IDs that can access the bucket.
  final pulumi.Input<List<String>?>? readOnlyAccessAccounts,

  /// The names of the Lightsail resources for which to set bucket access.
  final pulumi.Input<List<String>?>? resourcesReceivingAccess,

  /// An array of key-value pairs to apply to this resource.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The URL of the bucket.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ableToUpdateBundle': ?ableToUpdateBundle,
      'accessRules':
          ?pulumi.Input.mapOptionalInputValue<
            AccessRulesResponse,
            Map<String, dynamic>
          >(accessRules, (value) => value.toMap()),
      'bucketArn': ?bucketArn,
      'bucketName': ?bucketName,
      'bundleId': ?bundleId,
      'objectVersioning': ?objectVersioning,
      'readOnlyAccessAccounts': ?readOnlyAccessAccounts,
      'resourcesReceivingAccess': ?resourcesReceivingAccess,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ableToUpdateBundle: pulumi.decodeOptionalInput(
        map['ableToUpdateBundle'],
        pulumi.decodeBool,
      ),
      accessRules: pulumi.decodeOptionalObjectInput(
        map['accessRules'],
        AccessRulesResponse.fromMap,
      ),
      bucketArn: pulumi.decodeOptionalInput(
        map['bucketArn'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      objectVersioning: pulumi.decodeOptionalInput(
        map['objectVersioning'],
        pulumi.decodeBool,
      ),
      readOnlyAccessAccounts: pulumi.decodeOptionalInput(
        map['readOnlyAccessAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourcesReceivingAccess: pulumi.decodeOptionalInput(
        map['resourcesReceivingAccess'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
