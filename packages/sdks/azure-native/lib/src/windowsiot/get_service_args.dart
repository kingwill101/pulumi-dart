// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_windowsiot_get_service_args_doc}
/// Arguments for getService.
/// {@endtemplate}
/// {@macro pulumi_windowsiot_get_service_args_doc}
class const GetServiceArgs({
  /// The name of the Windows IoT Device Service.
  required final pulumi.Input<String> deviceName,

  /// The name of the resource group that contains the Windows IoT Device Service.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
