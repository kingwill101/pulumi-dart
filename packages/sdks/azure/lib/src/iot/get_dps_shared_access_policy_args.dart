// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_get_dps_shared_access_policy_get_dps_shared_access_policy_args_doc}
/// Arguments for getDpsSharedAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_iot_get_dps_shared_access_policy_get_dps_shared_access_policy_args_doc}
class const GetDpsSharedAccessPolicyArgs({
  /// Specifies the name of the IoT Hub Device Provisioning service to which the Shared Access Policy belongs.
  required final pulumi.Input<String> iothubDpsName,

  /// Specifies the name of the IotHub Shared Access Policy.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group under which the IotHub Shared Access Policy resource exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iothubDpsName': iothubDpsName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iothubDpsName: pulumi.decodeInput(
        map['iothubDpsName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
