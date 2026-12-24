// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_container_args_doc}
/// The set of arguments for Container.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_container_args_doc}
class const ContainerArgs({
  /// The container name.
  final pulumi.Input<String?>? containerName,

  /// DataFormat for Container
  required final pulumi.Input<dynamic> dataFormat,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The Storage Account Name
  required final pulumi.Input<String> storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'dataFormat': dataFormat,
      'deviceName': deviceName,
      'resourceGroupName': resourceGroupName,
      'storageAccountName': storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeInput(map['dataFormat'], (value) => value),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
