// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_server_communication_link_args_doc}
/// Arguments for getServerCommunicationLink.
/// {@endtemplate}
/// {@macro pulumi_sql_get_server_communication_link_args_doc}
class const GetServerCommunicationLinkArgs({
  /// The name of the server communication link.
  required final pulumi.Input<String> communicationLinkName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communicationLinkName': communicationLinkName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communicationLinkName: pulumi.decodeInput(
        map['communicationLinkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
