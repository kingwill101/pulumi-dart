// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_list_order_dcaccess_code_args_doc}
/// Arguments for listOrderDCAccessCode.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_list_order_dcaccess_code_args_doc}
class const ListOrderDCAccessCodeArgs({
  /// The device name
  required final pulumi.Input<String> deviceName,

  /// The resource group name.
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
