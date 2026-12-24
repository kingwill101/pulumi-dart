// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_get_shared_access_policy_get_shared_access_policy_args_doc}
/// Arguments for getSharedAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_iot_get_shared_access_policy_get_shared_access_policy_args_doc}
class const GetSharedAccessPolicyArgs({
  /// The name of the IoTHub to which this Shared Access Policy belongs.
  required final pulumi.Input<String> iothubName,

  /// Specifies the name of the IotHub Shared Access Policy resource.
  required final pulumi.Input<String> name,

  /// The name of the resource group under which the IotHub Shared Access Policy resource has to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iothubName': iothubName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iothubName: pulumi.decodeInput(map['iothubName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
