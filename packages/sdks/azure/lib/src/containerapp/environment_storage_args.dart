// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerapp_environment_storage_environment_storage_args_doc}
/// The set of arguments for EnvironmentStorage.
/// {@endtemplate}
/// {@macro pulumi_containerapp_environment_storage_environment_storage_args_doc}
class const EnvironmentStorageArgs({
  /// The Storage Account Access Key.
  final pulumi.Input<String?>? accessKey,

  /// The access mode to connect this storage to the Container App. Possible values include `ReadOnly` and `ReadWrite`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> accessMode,

  /// The Azure Storage Account in which the Share to be used is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? accountName,

  /// The ID of the Container App Environment to which this storage belongs. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerAppEnvironmentId,

  /// The name for this Container App Environment Storage. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The NFS server to use for the Azure File Share, the format will be `yourstorageaccountname.file.core.windows.net`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? nfsServerUrl,

  /// The name of the Azure Storage Share to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'accessMode': accessMode,
      'accountName': ?accountName,
      'containerAppEnvironmentId': containerAppEnvironmentId,
      'name': ?name,
      'nfsServerUrl': ?nfsServerUrl,
      'shareName': shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
      accessMode: pulumi.decodeInput(map['accessMode'], pulumi.decodeString),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      containerAppEnvironmentId: pulumi.decodeInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nfsServerUrl: pulumi.decodeOptionalInput(
        map['nfsServerUrl'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
    );
  }
}
