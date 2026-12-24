// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_availability_group_static_iplistener_properties.dart';

/// The specifications of the availability group state
class const AvailabilityGroupInfo({
  /// Specifies whether this is a basic availability group.
  final pulumi.Input<bool?>? basicFeatures,

  /// Specifies whether the availability group supports failover for database health conditions.
  final pulumi.Input<bool?>? dbFailover,

  /// Specifies whether DTC support has been enabled for this availability group.
  final pulumi.Input<bool?>? dtcSupport,

  /// User-defined failure condition level under which an automatic failover must be triggered.
  final pulumi.Input<int?>? failureConditionLevel,

  /// Wait time (in milliseconds) for the sp_server_diagnostics system stored procedure to return server-health information, before the server instance is assumed to be slow or not responding.
  final pulumi.Input<int?>? healthCheckTimeout,

  /// SQL Server availability group contained system databases.
  final pulumi.Input<bool?>? isContained,

  /// Specifies whether this is a distributed availability group.
  final pulumi.Input<bool?>? isDistributed,

  /// The listener for the sql server availability group
  final pulumi.Input<SqlAvailabilityGroupStaticIPListenerProperties?>? listener,

  /// The number of secondary replicas that must be in a synchronized state for a commit to complete.
  final pulumi.Input<int?>? requiredSynchronizedSecondariesToCommit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicFeatures': ?basicFeatures,
      'dbFailover': ?dbFailover,
      'dtcSupport': ?dtcSupport,
      'failureConditionLevel': ?failureConditionLevel,
      'healthCheckTimeout': ?healthCheckTimeout,
      'isContained': ?isContained,
      'isDistributed': ?isDistributed,
      'listener':
          ?pulumi.Input.mapOptionalInputValue<
            SqlAvailabilityGroupStaticIPListenerProperties,
            Map<String, dynamic>
          >(listener, (value) => value.toMap()),
      'requiredSynchronizedSecondariesToCommit':
          ?requiredSynchronizedSecondariesToCommit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicFeatures: pulumi.decodeOptionalInput(
        map['basicFeatures'],
        pulumi.decodeBool,
      ),
      dbFailover: pulumi.decodeOptionalInput(
        map['dbFailover'],
        pulumi.decodeBool,
      ),
      dtcSupport: pulumi.decodeOptionalInput(
        map['dtcSupport'],
        pulumi.decodeBool,
      ),
      failureConditionLevel: pulumi.decodeOptionalInput(
        map['failureConditionLevel'],
        pulumi.decodeInt,
      ),
      healthCheckTimeout: pulumi.decodeOptionalInput(
        map['healthCheckTimeout'],
        pulumi.decodeInt,
      ),
      isContained: pulumi.decodeOptionalInput(
        map['isContained'],
        pulumi.decodeBool,
      ),
      isDistributed: pulumi.decodeOptionalInput(
        map['isDistributed'],
        pulumi.decodeBool,
      ),
      listener: pulumi.decodeOptionalObjectInput(
        map['listener'],
        SqlAvailabilityGroupStaticIPListenerProperties.fromMap,
      ),
      requiredSynchronizedSecondariesToCommit: pulumi.decodeOptionalInput(
        map['requiredSynchronizedSecondariesToCommit'],
        pulumi.decodeInt,
      ),
    );
  }
}
