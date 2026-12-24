// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_blocklist_item_properties.dart';

/// {@template pulumi_machinelearningservices_connection_rai_blocklist_item_args_doc}
/// The set of arguments for ConnectionRaiBlocklistItem.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_connection_rai_blocklist_item_args_doc}
class const ConnectionRaiBlocklistItemArgs({
  /// Friendly name of the workspace connection
  required final pulumi.Input<String> connectionName,

  /// RAI Custom Blocklist Item properties.
  required final pulumi.Input<RaiBlocklistItemProperties> properties,

  /// Api version used by proxy call
  final pulumi.Input<String?>? proxyApiVersion,

  /// Name of the RaiBlocklist Item
  final pulumi.Input<String?>? raiBlocklistItemName,

  /// The name of the RaiBlocklist.
  required final pulumi.Input<String> raiBlocklistName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'properties':
          pulumi.Input.mapInputValue<
            RaiBlocklistItemProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'proxyApiVersion': ?proxyApiVersion,
      'raiBlocklistItemName': ?raiBlocklistItemName,
      'raiBlocklistName': raiBlocklistName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        RaiBlocklistItemProperties.fromMap,
      ),
      proxyApiVersion: pulumi.decodeOptionalInput(
        map['proxyApiVersion'],
        pulumi.decodeString,
      ),
      raiBlocklistItemName: pulumi.decodeOptionalInput(
        map['raiBlocklistItemName'],
        pulumi.decodeString,
      ),
      raiBlocklistName: pulumi.decodeInput(
        map['raiBlocklistName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
