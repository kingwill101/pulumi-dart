// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_compute_capacity.dart';
import 'fleet_domain_join_info.dart';
import 'fleet_vpc_config.dart';

/// Input properties used for looking up and filtering Fleet resources.
class const FleetState({
  /// ARN of the AppStream fleet.
  final pulumi.Input<String?>? arn,

  /// Configuration block for the desired capacity of the fleet. See below.
  final pulumi.Input<FleetComputeCapacity?>? computeCapacity,

  /// Date and time, in UTC and extended RFC 3339 format, when the fleet was created.
  final pulumi.Input<String?>? createdTime,

  /// Description to display.
  final pulumi.Input<String?>? description,

  /// Amount of time that a streaming session remains active after users disconnect.
  final pulumi.Input<int?>? disconnectTimeoutInSeconds,

  /// Human-readable friendly name for the AppStream fleet.
  final pulumi.Input<String?>? displayName,

  /// Configuration block for the name of the directory and organizational unit (OU) to use to join the fleet to a Microsoft Active Directory domain. See below.
  final pulumi.Input<FleetDomainJoinInfo?>? domainJoinInfo,

  /// Enables or disables default internet access for the fleet.
  final pulumi.Input<bool?>? enableDefaultInternetAccess,

  /// Fleet type. Valid values are: `ON_DEMAND`, `ALWAYS_ON`
  final pulumi.Input<String?>? fleetType,

  /// ARN of the IAM role to apply to the fleet.
  final pulumi.Input<String?>? iamRoleArn,

  /// Amount of time that users can be idle (inactive) before they are disconnected from their streaming session and the `disconnectTimeoutInSeconds` time interval begins. Defaults to `0`. Valid value is between `60` and `3600 `seconds.
  final pulumi.Input<int?>? idleDisconnectTimeoutInSeconds,

  /// ARN of the public, private, or shared image to use.
  final pulumi.Input<String?>? imageArn,

  /// Name of the image used to create the fleet.
  final pulumi.Input<String?>? imageName,

  /// Instance type to use when launching fleet instances.
  final pulumi.Input<String?>? instanceType,

  /// Maximum number of user sessions on an instance. This only applies to multi-session fleets.
  final pulumi.Input<int?>? maxSessionsPerInstance,

  /// Maximum amount of time that a streaming session can remain active, in seconds.
  final pulumi.Input<int?>? maxUserDurationInSeconds,

  /// Unique name for the fleet.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the fleet. Can be `STARTING`, `RUNNING`, `STOPPING` or `STOPPED`
  final pulumi.Input<String?>? state,

  /// AppStream 2.0 view that is displayed to your users when they stream from the fleet. When `APP` is specified, only the windows of applications opened by users display. When `DESKTOP` is specified, the standard desktop that is provided by the operating system displays. If not specified, defaults to `APP`.
  final pulumi.Input<String?>? streamView,

  /// Map of tags to attach to AppStream instances.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for the VPC configuration for the image builder. See below.
  final pulumi.Input<FleetVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'computeCapacity':
          ?pulumi.Input.mapOptionalInputValue<
            FleetComputeCapacity,
            Map<String, dynamic>
          >(computeCapacity, (value) => value.toMap()),
      'createdTime': ?createdTime,
      'description': ?description,
      'disconnectTimeoutInSeconds': ?disconnectTimeoutInSeconds,
      'displayName': ?displayName,
      'domainJoinInfo':
          ?pulumi.Input.mapOptionalInputValue<
            FleetDomainJoinInfo,
            Map<String, dynamic>
          >(domainJoinInfo, (value) => value.toMap()),
      'enableDefaultInternetAccess': ?enableDefaultInternetAccess,
      'fleetType': ?fleetType,
      'iamRoleArn': ?iamRoleArn,
      'idleDisconnectTimeoutInSeconds': ?idleDisconnectTimeoutInSeconds,
      'imageArn': ?imageArn,
      'imageName': ?imageName,
      'instanceType': ?instanceType,
      'maxSessionsPerInstance': ?maxSessionsPerInstance,
      'maxUserDurationInSeconds': ?maxUserDurationInSeconds,
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'streamView': ?streamView,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FleetVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      computeCapacity: pulumi.decodeOptionalObjectInput(
        map['computeCapacity'],
        FleetComputeCapacity.fromMap,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disconnectTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['disconnectTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      domainJoinInfo: pulumi.decodeOptionalObjectInput(
        map['domainJoinInfo'],
        FleetDomainJoinInfo.fromMap,
      ),
      enableDefaultInternetAccess: pulumi.decodeOptionalInput(
        map['enableDefaultInternetAccess'],
        pulumi.decodeBool,
      ),
      fleetType: pulumi.decodeOptionalInput(
        map['fleetType'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      idleDisconnectTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['idleDisconnectTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      imageArn: pulumi.decodeOptionalInput(
        map['imageArn'],
        pulumi.decodeString,
      ),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      maxSessionsPerInstance: pulumi.decodeOptionalInput(
        map['maxSessionsPerInstance'],
        pulumi.decodeInt,
      ),
      maxUserDurationInSeconds: pulumi.decodeOptionalInput(
        map['maxUserDurationInSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      streamView: pulumi.decodeOptionalInput(
        map['streamView'],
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
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        FleetVpcConfig.fromMap,
      ),
    );
  }
}
