// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication info when auth_type is AzureSynapseAnalyticsSinkConnector
class const AzureSynapseAnalyticsSinkConnectorServiceInfoResponse({
  /// The connector service type.
  /// Expected value is 'AzureSynapseAnalyticsSinkConnector'.
  required final pulumi.Input<String> connectorServiceType,

  /// Azure Synapse Dedicated SQL Pool Database Name
  final pulumi.Input<String?>? synapseSqlDatabaseName,

  /// Azure Synapse SQL login details
  final pulumi.Input<String?>? synapseSqlPassword,

  /// Azure Synapse Analytics SQL Server Name
  final pulumi.Input<String?>? synapseSqlServerName,

  /// Azure Synapse SQL login details
  final pulumi.Input<String?>? synapseSqlUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorServiceType': connectorServiceType,
      'synapseSqlDatabaseName': ?synapseSqlDatabaseName,
      'synapseSqlPassword': ?synapseSqlPassword,
      'synapseSqlServerName': ?synapseSqlServerName,
      'synapseSqlUser': ?synapseSqlUser,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorServiceType: pulumi.decodeInput(
        map['connectorServiceType'],
        pulumi.decodeString,
      ),
      synapseSqlDatabaseName: pulumi.decodeOptionalInput(
        map['synapseSqlDatabaseName'],
        pulumi.decodeString,
      ),
      synapseSqlPassword: pulumi.decodeOptionalInput(
        map['synapseSqlPassword'],
        pulumi.decodeString,
      ),
      synapseSqlServerName: pulumi.decodeOptionalInput(
        map['synapseSqlServerName'],
        pulumi.decodeString,
      ),
      synapseSqlUser: pulumi.decodeOptionalInput(
        map['synapseSqlUser'],
        pulumi.decodeString,
      ),
    );
  }
}
