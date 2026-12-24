// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_application_setting.dart';
import 'pool_capacity.dart';
import 'pool_timeout_setting.dart';
import 'pool_timeouts.dart';

/// {@template pulumi_workspaces_pool_pool_args_doc}
/// The set of arguments for Pool.
/// {@endtemplate}
/// {@macro pulumi_workspaces_pool_pool_args_doc}
class const PoolArgs({
  /// Application settings configuration for the WorkSpaces Pool. See `applicationSettings` Block below.
  final pulumi.Input<List<PoolApplicationSetting>?>? applicationSettings,

  /// ID of the bundle for the WorkSpaces Pool.
  required final pulumi.Input<String> bundleId,

  /// Capacity configuration for the WorkSpaces Pool. See `capacity` below.
  final pulumi.Input<PoolCapacity?>? capacity,

  /// Description of the WorkSpaces Pool.
  required final pulumi.Input<String> description,

  /// ID of the directory for the WorkSpaces Pool.
  required final pulumi.Input<String> directoryId,

  /// Name of the WorkSpaces Pool. This cannot be changed after creation.
  required final pulumi.Input<String> poolName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Running mode of the WorkSpaces Pool. Valid values are `AUTO_STOP` and `ALWAYS_ON`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> runningMode,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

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
      'bundleId': bundleId,
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            PoolCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'description': description,
      'directoryId': directoryId,
      'poolName': poolName,
      'region': ?region,
      'runningMode': runningMode,
      'tags': ?tags,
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
      bundleId: pulumi.decodeInput(map['bundleId'], pulumi.decodeString),
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        PoolCapacity.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runningMode: pulumi.decodeInput(map['runningMode'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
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
