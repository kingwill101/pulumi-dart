// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_managed_instance_key_args_doc}
/// The set of arguments for ManagedInstanceKey.
/// {@endtemplate}
/// {@macro pulumi_sql_managed_instance_key_args_doc}
class const ManagedInstanceKeyArgs({
  /// The name of the managed instance key to be operated on (updated or created).
  final pulumi.Input<String?>? keyName,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The key type like 'ServiceManaged', 'AzureKeyVault'.
  required final pulumi.Input<dynamic> serverKeyType,

  /// The URI of the key. If the ServerKeyType is AzureKeyVault, then the URI is required.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'managedInstanceName': managedInstanceName,
      'resourceGroupName': resourceGroupName,
      'serverKeyType': serverKeyType,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverKeyType: pulumi.decodeInput(map['serverKeyType'], (value) => value),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
