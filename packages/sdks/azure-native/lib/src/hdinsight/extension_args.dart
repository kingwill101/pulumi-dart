// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hdinsight_extension_args_doc}
/// The set of arguments for Extension.
/// {@endtemplate}
/// {@macro pulumi_hdinsight_extension_args_doc}
class const ExtensionArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the cluster extension.
  final pulumi.Input<String?>? extensionName,

  /// The certificate for the cluster monitoring extensions.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The workspace ID for the cluster monitoring extension.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'extensionName': ?extensionName,
      'primaryKey': ?primaryKey,
      'resourceGroupName': resourceGroupName,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      extensionName: pulumi.decodeOptionalInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
