// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_hub_device_update_instance_diagnostic_storage_account.dart';

/// {@template pulumi_iot_iot_hub_device_update_instance_iot_hub_device_update_instance_args_doc}
/// The set of arguments for IotHubDeviceUpdateInstance.
/// {@endtemplate}
/// {@macro pulumi_iot_iot_hub_device_update_instance_iot_hub_device_update_instance_args_doc}
class const IotHubDeviceUpdateInstanceArgs({
  /// Specifies the ID of the IoT Hub Device Update Account where the IoT Hub Device Update Instance exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> deviceUpdateAccountId,

  /// Whether the diagnostic log collection is enabled. Possible values are `true` and `false`. Defaults to `false`.
  final pulumi.Input<bool?>? diagnosticEnabled,

  /// A `diagnosticStorageAccount` block as defined below.
  final pulumi.Input<IotHubDeviceUpdateInstanceDiagnosticStorageAccount?>?
  diagnosticStorageAccount,

  /// Specifies the ID of the IoT Hub associated with the IoT Hub Device Update Instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubId,

  /// Specifies the name which should be used for this IoT Hub Device Update Instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the IoT Hub Device Update Instance.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceUpdateAccountId': deviceUpdateAccountId,
      'diagnosticEnabled': ?diagnosticEnabled,
      'diagnosticStorageAccount':
          ?pulumi.Input.mapOptionalInputValue<
            IotHubDeviceUpdateInstanceDiagnosticStorageAccount,
            Map<String, dynamic>
          >(diagnosticStorageAccount, (value) => value.toMap()),
      'iothubId': iothubId,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceUpdateAccountId: pulumi.decodeInput(
        map['deviceUpdateAccountId'],
        pulumi.decodeString,
      ),
      diagnosticEnabled: pulumi.decodeOptionalInput(
        map['diagnosticEnabled'],
        pulumi.decodeBool,
      ),
      diagnosticStorageAccount: pulumi.decodeOptionalObjectInput(
        map['diagnosticStorageAccount'],
        IotHubDeviceUpdateInstanceDiagnosticStorageAccount.fromMap,
      ),
      iothubId: pulumi.decodeInput(map['iothubId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
