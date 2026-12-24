// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_high_availability_config.dart';
import 'environment_storage_configuration.dart';
import 'environment_timeouts.dart';

/// Input properties used for looking up and filtering Environment resources.
class const EnvironmentState({
  /// Whether to apply configuration changes during the preferred maintenance window instead of immediately.
  final pulumi.Input<bool?>? applyChangesDuringMaintenanceWindow,

  /// ARN of the Environment.
  final pulumi.Input<String?>? arn,

  /// Description of the runtime environment.
  final pulumi.Input<String?>? description,

  /// Engine type must be `microfocus` or `bluage`.
  final pulumi.Input<String?>? engineType,

  /// Specific version of the engine for the Environment.
  final pulumi.Input<String?>? engineVersion,

  /// ID of the Environment.
  final pulumi.Input<String?>? environmentId,

  /// Force update the environment even if applications are running.
  final pulumi.Input<bool?>? forceUpdate,
  final pulumi.Input<EnvironmentHighAvailabilityConfig?>?
  highAvailabilityConfig,

  /// M2 Instance Type.
  final pulumi.Input<String?>? instanceType,

  /// ARN of the KMS key to use for the Environment.
  final pulumi.Input<String?>? kmsKeyId,

  /// ARN of the load balancer created by the Environment.
  final pulumi.Input<String?>? loadBalancerArn,

  /// Name of the runtime environment. Must be unique within the account.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Configures the maintenance window that you want for the runtime environment. The maintenance window must have the format `ddd:hh24:mi-ddd:hh24:mi` and must be less than 24 hours. If not provided a random value will be used.
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Allow applications deployed to this environment to be publicly accessible.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of security group IDs.
  final pulumi.Input<List<String>?>? securityGroupIds,
  final pulumi.Input<EnvironmentStorageConfiguration?>? storageConfiguration,

  /// List of subnet IDs to deploy environment to.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Key-value tags for the place index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<EnvironmentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyChangesDuringMaintenanceWindow':
          ?applyChangesDuringMaintenanceWindow,
      'arn': ?arn,
      'description': ?description,
      'engineType': ?engineType,
      'engineVersion': ?engineVersion,
      'environmentId': ?environmentId,
      'forceUpdate': ?forceUpdate,
      'highAvailabilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentHighAvailabilityConfig,
            Map<String, dynamic>
          >(highAvailabilityConfig, (value) => value.toMap()),
      'instanceType': ?instanceType,
      'kmsKeyId': ?kmsKeyId,
      'loadBalancerArn': ?loadBalancerArn,
      'name': ?name,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'storageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentStorageConfiguration,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyChangesDuringMaintenanceWindow: pulumi.decodeOptionalInput(
        map['applyChangesDuringMaintenanceWindow'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engineType: pulumi.decodeOptionalInput(
        map['engineType'],
        pulumi.decodeString,
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      forceUpdate: pulumi.decodeOptionalInput(
        map['forceUpdate'],
        pulumi.decodeBool,
      ),
      highAvailabilityConfig: pulumi.decodeOptionalObjectInput(
        map['highAvailabilityConfig'],
        EnvironmentHighAvailabilityConfig.fromMap,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      loadBalancerArn: pulumi.decodeOptionalInput(
        map['loadBalancerArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      preferredMaintenanceWindow: pulumi.decodeOptionalInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageConfiguration'],
        EnvironmentStorageConfiguration.fromMap,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        EnvironmentTimeouts.fromMap,
      ),
    );
  }
}
