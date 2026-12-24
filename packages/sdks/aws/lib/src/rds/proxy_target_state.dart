// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProxyTarget resources.
class const ProxyTargetState({
  /// DB cluster identifier.
  final pulumi.Input<String?>? dbClusterIdentifier,

  /// DB instance identifier.
  final pulumi.Input<String?>? dbInstanceIdentifier,

  /// Name of the DB proxy.
  final pulumi.Input<String?>? dbProxyName,

  /// Hostname for the target RDS DB Instance. Only returned for `RDS_INSTANCE` type.
  final pulumi.Input<String?>? endpoint,

  /// Port for the target RDS DB Instance or Aurora DB Cluster.
  final pulumi.Input<int?>? port,

  /// Identifier representing the DB Instance or DB Cluster target.
  final pulumi.Input<String?>? rdsResourceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN for the DB instance or DB cluster. Currently not returned by the RDS API.
  final pulumi.Input<String?>? targetArn,

  /// Name of the target group.
  final pulumi.Input<String?>? targetGroupName,

  /// DB Cluster identifier for the DB Instance target. Not returned unless manually importing an `RDS_INSTANCE` target that is part of a DB Cluster.
  final pulumi.Input<String?>? trackedClusterId,

  /// Type of targetE.g., `RDS_INSTANCE` or `TRACKED_CLUSTER`
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbClusterIdentifier': ?dbClusterIdentifier,
      'dbInstanceIdentifier': ?dbInstanceIdentifier,
      'dbProxyName': ?dbProxyName,
      'endpoint': ?endpoint,
      'port': ?port,
      'rdsResourceId': ?rdsResourceId,
      'region': ?region,
      'targetArn': ?targetArn,
      'targetGroupName': ?targetGroupName,
      'trackedClusterId': ?trackedClusterId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbClusterIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbInstanceIdentifier: pulumi.decodeOptionalInput(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      dbProxyName: pulumi.decodeOptionalInput(
        map['dbProxyName'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      rdsResourceId: pulumi.decodeOptionalInput(
        map['rdsResourceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetArn: pulumi.decodeOptionalInput(
        map['targetArn'],
        pulumi.decodeString,
      ),
      targetGroupName: pulumi.decodeOptionalInput(
        map['targetGroupName'],
        pulumi.decodeString,
      ),
      trackedClusterId: pulumi.decodeOptionalInput(
        map['trackedClusterId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
