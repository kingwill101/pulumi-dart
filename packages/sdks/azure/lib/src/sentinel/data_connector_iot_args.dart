// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_data_connector_iot_data_connector_iot_args_doc}
/// The set of arguments for DataConnectorIot.
/// {@endtemplate}
/// {@macro pulumi_sentinel_data_connector_iot_data_connector_iot_args_doc}
class const DataConnectorIotArgs({
  /// The ID of the Log Analytics Workspace that this Iot Data Connector resides in. Changing this forces a new Iot Data Connector to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name which should be used for this Iot Data Connector. Changing this forces a new Iot Data Connector to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the subscription that this Iot Data Connector connects to. Changing this forces a new Iot Data Connector to be created.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
