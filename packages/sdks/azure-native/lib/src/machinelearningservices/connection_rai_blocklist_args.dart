// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_blocklist_properties.dart';

/// {@template pulumi_machinelearningservices_connection_rai_blocklist_args_doc}
/// The set of arguments for ConnectionRaiBlocklist.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_connection_rai_blocklist_args_doc}
class const ConnectionRaiBlocklistArgs({
  /// Friendly name of the workspace connection
  required final pulumi.Input<String> connectionName,

  /// RAI Custom Blocklist properties.
  required final pulumi.Input<RaiBlocklistProperties> properties,

  /// Api version used by proxy call
  final pulumi.Input<String?>? proxyApiVersion,

  /// The name of the RaiBlocklist.
  final pulumi.Input<String?>? raiBlocklistName,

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
            RaiBlocklistProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'proxyApiVersion': ?proxyApiVersion,
      'raiBlocklistName': ?raiBlocklistName,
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
        RaiBlocklistProperties.fromMap,
      ),
      proxyApiVersion: pulumi.decodeOptionalInput(
        map['proxyApiVersion'],
        pulumi.decodeString,
      ),
      raiBlocklistName: pulumi.decodeOptionalInput(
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
