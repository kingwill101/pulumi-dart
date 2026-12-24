// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_cache_behavior.dart';
import 'distribution_cache_behavior_settings.dart';
import 'distribution_default_cache_behavior.dart';
import 'distribution_origin.dart';

/// {@template pulumi_lightsail_distribution_distribution_args_doc}
/// The set of arguments for Distribution.
/// {@endtemplate}
/// {@macro pulumi_lightsail_distribution_distribution_args_doc}
class const DistributionArgs({
  /// Bundle ID to use for the distribution.
  required final pulumi.Input<String> bundleId,

  /// Cache behavior settings of the distribution. See below.
  final pulumi.Input<DistributionCacheBehaviorSettings?>? cacheBehaviorSettings,

  /// Per-path cache behavior of the distribution. See below.
  final pulumi.Input<List<DistributionCacheBehavior>?>? cacheBehaviors,

  /// Name of the SSL/TLS certificate attached to the distribution.
  final pulumi.Input<String?>? certificateName,

  /// Default cache behavior of the distribution. See below.
  required final pulumi.Input<DistributionDefaultCacheBehavior>
  defaultCacheBehavior,

  /// IP address type of the distribution. Valid values: `dualstack`, `ipv4`. Default: `dualstack`.
  final pulumi.Input<String?>? ipAddressType,

  /// Whether the distribution is enabled. Default: `true`.
  final pulumi.Input<bool?>? isEnabled,

  /// Name of the distribution.
  final pulumi.Input<String?>? name,

  /// Origin resource of the distribution, such as a Lightsail instance, bucket, or load balancer. See below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<DistributionOrigin> origin,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags for the Lightsail Distribution. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': bundleId,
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
      'defaultCacheBehavior':
          pulumi.Input.mapInputValue<
            DistributionDefaultCacheBehavior,
            Map<String, dynamic>
          >(defaultCacheBehavior, (value) => value.toMap()),
      'ipAddressType': ?ipAddressType,
      'isEnabled': ?isEnabled,
      'name': ?name,
      'origin':
          pulumi.Input.mapInputValue<DistributionOrigin, Map<String, dynamic>>(
            origin,
            (value) => value.toMap(),
          ),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeInput(map['bundleId'], pulumi.decodeString),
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
      defaultCacheBehavior: pulumi.decodeObjectInput(
        map['defaultCacheBehavior'],
        DistributionDefaultCacheBehavior.fromMap,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      origin: pulumi.decodeObjectInput(
        map['origin'],
        DistributionOrigin.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
