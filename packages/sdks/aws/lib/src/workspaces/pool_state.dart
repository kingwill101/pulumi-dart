// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_application_setting.dart';
import 'pool_capacity.dart';
import 'pool_capacity_status.dart';
import 'pool_timeout_setting.dart';
import 'pool_timeouts.dart';

/// Input properties used for looking up and filtering Pool resources.
class const PoolState({
  /// Application settings configuration for the WorkSpaces Pool. See `applicationSettings` Block below.
  final pulumi.Input<List<PoolApplicationSetting>?>? applicationSettings,

  /// ID of the bundle for the WorkSpaces Pool.
  final pulumi.Input<String?>? bundleId,

  /// Capacity configuration for the WorkSpaces Pool. See `capacity` below.
  final pulumi.Input<PoolCapacity?>? capacity,

  /// Capacity status of the WorkSpaces Pool. See `capacityStatus` Block below.
  final pulumi.Input<List<PoolCapacityStatus>?>? capacityStatuses,

  /// Date and time the WorkSpaces Pool was created.
  final pulumi.Input<String?>? createdAt,

  /// Description of the WorkSpaces Pool.
  final pulumi.Input<String?>? description,

  /// ID of the directory for the WorkSpaces Pool.
  final pulumi.Input<String?>? directoryId,

  /// ARN of the WorkSpaces Pool.
  final pulumi.Input<String?>? poolArn,

  /// ID of the WorkSpaces Pool.
  final pulumi.Input<String?>? poolId,

  /// Name of the WorkSpaces Pool. This cannot be changed after creation.
  final pulumi.Input<String?>? poolName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Running mode of the WorkSpaces Pool. Valid values are `AUTO_STOP` and `ALWAYS_ON`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? runningMode,

  /// S3 bucket where application settings are stored when `applicationSettings` is enabled.
  final pulumi.Input<String?>? s3BucketName,

  /// Current state of the WorkSpaces Pool.
  final pulumi.Input<String?>? state,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Timeout settings configuration for the WorkSpaces Pool. See `timeoutSettings` Block below.
  final pulumi.Input<List<PoolTimeoutSetting>?>? timeoutSettings,
  final pulumi.Input<PoolTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolApplicationSetting>,
            List<Map<String, dynamic>>
          >(
            applicationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  PoolApplicationSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bundleId': ?bundleId,
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            PoolCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'capacityStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolCapacityStatus>,
            List<Map<String, dynamic>>
          >(
            capacityStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  PoolCapacityStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': ?createdAt,
      'description': ?description,
      'directoryId': ?directoryId,
      'poolArn': ?poolArn,
      'poolId': ?poolId,
      'poolName': ?poolName,
      'region': ?region,
      'runningMode': ?runningMode,
      's3BucketName': ?s3BucketName,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeoutSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolTimeoutSetting>,
            List<Map<String, dynamic>>
          >(
            timeoutSettings,
            (value) =>
                pulumi.Input.encodeList<
                  PoolTimeoutSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PoolTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationSettings: pulumi.decodeOptionalInput(
        map['applicationSettings'],
        (value) =>
            pulumi.decodeObjectList(value, PoolApplicationSetting.fromMap),
      ),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        PoolCapacity.fromMap,
      ),
      capacityStatuses: pulumi.decodeOptionalInput(
        map['capacityStatuses'],
        (value) => pulumi.decodeObjectList(value, PoolCapacityStatus.fromMap),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      poolArn: pulumi.decodeOptionalInput(map['poolArn'], pulumi.decodeString),
      poolId: pulumi.decodeOptionalInput(map['poolId'], pulumi.decodeString),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runningMode: pulumi.decodeOptionalInput(
        map['runningMode'],
        pulumi.decodeString,
      ),
      s3BucketName: pulumi.decodeOptionalInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutSettings: pulumi.decodeOptionalInput(
        map['timeoutSettings'],
        (value) => pulumi.decodeObjectList(value, PoolTimeoutSetting.fromMap),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PoolTimeouts.fromMap,
      ),
    );
  }
}
