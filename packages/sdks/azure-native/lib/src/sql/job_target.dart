// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_target_group_membership_type.dart';

/// A job target, for example a specific database or a container of databases that is evaluated during job execution.
class JobTarget {
  /// The target database name.
  final pulumi.Input<String?>? databaseName;

  /// The target elastic pool name.
  final pulumi.Input<String?>? elasticPoolName;

  /// Whether the target is included or excluded from the group.
  final pulumi.Input<JobTargetGroupMembershipType?>? membershipType;

  /// The resource ID of the credential that is used during job execution to connect to the target and determine the list of databases inside the target.
  final pulumi.Input<String?>? refreshCredential;

  /// The target server name.
  final pulumi.Input<String?>? serverName;

  /// The target shard map.
  final pulumi.Input<String?>? shardMapName;

  /// The target type.
  final pulumi.Input<dynamic> type;

  /// Creates a new [JobTarget].
  /// [databaseName] The target database name.
  /// [elasticPoolName] The target elastic pool name.
  /// [membershipType] Whether the target is included or excluded from the group.
  /// [refreshCredential] The resource ID of the credential that is used during job execution to connect to the target and determine the list of databases inside the target.
  /// [serverName] The target server name.
  /// [shardMapName] The target shard map.
  /// [type] The target type.
  new({
    this.databaseName,
    this.elasticPoolName,
    pulumi.Input<JobTargetGroupMembershipType?>? membershipType,
    this.refreshCredential,
    this.serverName,
    this.shardMapName,
    required this.type,
  }) : membershipType =
           membershipType ??
           pulumi.Input.fromValue(
             JobTargetGroupMembershipType.fromValue('Include'),
           );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'elasticPoolName': ?elasticPoolName,
      'membershipType':
          ?pulumi.Input.mapOptionalInputValue<
            JobTargetGroupMembershipType,
            String
          >(membershipType, (value) => value.wireValue),
      'refreshCredential': ?refreshCredential,
      'serverName': ?serverName,
      'shardMapName': ?shardMapName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      elasticPoolName: pulumi.decodeOptionalInput(
        map['elasticPoolName'],
        pulumi.decodeString,
      ),
      membershipType: pulumi.decodeEnumOptionalInput(
        map['membershipType'],
        JobTargetGroupMembershipType.fromValue,
      ),
      refreshCredential: pulumi.decodeOptionalInput(
        map['refreshCredential'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      shardMapName: pulumi.decodeOptionalInput(
        map['shardMapName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
