// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_cache_behavior.dart';
import 'distribution_cache_behavior_settings.dart';
import 'distribution_default_cache_behavior.dart';
import 'distribution_location.dart';
import 'distribution_origin.dart';

/// Input properties used for looking up and filtering Distribution resources.
class const DistributionState({
  /// Alternate domain names of the distribution.
  final pulumi.Input<List<String>?>? alternativeDomainNames,

  /// ARN of the distribution.
  final pulumi.Input<String?>? arn,

  /// Bundle ID to use for the distribution.
  final pulumi.Input<String?>? bundleId,

  /// Cache behavior settings of the distribution. See below.
  final pulumi.Input<DistributionCacheBehaviorSettings?>? cacheBehaviorSettings,

  /// Per-path cache behavior of the distribution. See below.
  final pulumi.Input<List<DistributionCacheBehavior>?>? cacheBehaviors,

  /// Name of the SSL/TLS certificate attached to the distribution.
  final pulumi.Input<String?>? certificateName,

  /// Timestamp when the distribution was created.
  final pulumi.Input<String?>? createdAt,

  /// Default cache behavior of the distribution. See below.
  final pulumi.Input<DistributionDefaultCacheBehavior?>? defaultCacheBehavior,

  /// Domain name of the distribution.
  final pulumi.Input<String?>? domainName,

  /// IP address type of the distribution. Valid values: `dualstack`, `ipv4`. Default: `dualstack`.
  final pulumi.Input<String?>? ipAddressType,

  /// Whether the distribution is enabled. Default: `true`.
  final pulumi.Input<bool?>? isEnabled,

  /// Location of the distribution, such as the AWS Region and Availability Zone. See below.
  final pulumi.Input<List<DistributionLocation>?>? locations,

  /// Name of the distribution.
  final pulumi.Input<String?>? name,

  /// Origin resource of the distribution, such as a Lightsail instance, bucket, or load balancer. See below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<DistributionOrigin?>? origin,

  /// Public DNS of the origin.
  /// * `origin[0].resource_type` - Resource type of the origin resource (e.g., Instance).
  final pulumi.Input<String?>? originPublicDns,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Lightsail resource type (e.g., Distribution).
  final pulumi.Input<String?>? resourceType,

  /// Status of the distribution.
  final pulumi.Input<String?>? status,

  /// Support code. Include this code in your email to support when you have questions about your Lightsail distribution. This code enables our support team to look up your Lightsail information more easily.
  final pulumi.Input<String?>? supportCode,

  /// Map of tags for the Lightsail Distribution. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternativeDomainNames': ?alternativeDomainNames,
      'arn': ?arn,
      'bundleId': ?bundleId,
      'cacheBehaviorSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionCacheBehaviorSettings,
            Map<String, dynamic>
          >(cacheBehaviorSettings, (value) => value.toMap()),
      'cacheBehaviors':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionCacheBehavior>,
            List<Map<String, dynamic>>
          >(
            cacheBehaviors,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionCacheBehavior,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificateName': ?certificateName,
      'createdAt': ?createdAt,
      'defaultCacheBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionDefaultCacheBehavior,
            Map<String, dynamic>
          >(defaultCacheBehavior, (value) => value.toMap()),
      'domainName': ?domainName,
      'ipAddressType': ?ipAddressType,
      'isEnabled': ?isEnabled,
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionLocation>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'origin':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'originPublicDns': ?originPublicDns,
      'region': ?region,
      'resourceType': ?resourceType,
      'status': ?status,
      'supportCode': ?supportCode,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternativeDomainNames: pulumi.decodeOptionalInput(
        map['alternativeDomainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      cacheBehaviorSettings: pulumi.decodeOptionalObjectInput(
        map['cacheBehaviorSettings'],
        DistributionCacheBehaviorSettings.fromMap,
      ),
      cacheBehaviors: pulumi.decodeOptionalInput(
        map['cacheBehaviors'],
        (value) =>
            pulumi.decodeObjectList(value, DistributionCacheBehavior.fromMap),
      ),
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      defaultCacheBehavior: pulumi.decodeOptionalObjectInput(
        map['defaultCacheBehavior'],
        DistributionDefaultCacheBehavior.fromMap,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, DistributionLocation.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      origin: pulumi.decodeOptionalObjectInput(
        map['origin'],
        DistributionOrigin.fromMap,
      ),
      originPublicDns: pulumi.decodeOptionalInput(
        map['originPublicDns'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      supportCode: pulumi.decodeOptionalInput(
        map['supportCode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
