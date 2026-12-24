// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_account.dart';

/// {@template pulumi_appplatform_storage_args_doc}
/// The set of arguments for Storage.
/// {@endtemplate}
/// {@macro pulumi_appplatform_storage_args_doc}
class const StorageArgs({
  /// Properties of the storage resource payload.
  final pulumi.Input<StorageAccount?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,

  /// The name of the storage resource.
  final pulumi.Input<String?>? storageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            StorageAccount,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'storageName': ?storageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        StorageAccount.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      storageName: pulumi.decodeOptionalInput(
        map['storageName'],
        pulumi.decodeString,
      ),
    );
  }
}
