// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mysqldiscovery_get_my_sqlserver_args_doc}
/// Arguments for getMySQLServer.
/// {@endtemplate}
/// {@macro pulumi_mysqldiscovery_get_my_sqlserver_args_doc}
class const GetMySQLServerArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of Server
  required final pulumi.Input<String> serverName,

  /// The name of Site
  required final pulumi.Input<String> siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'siteName': siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
    );
  }
}
