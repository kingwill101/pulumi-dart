// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_data_controller_args_doc}
/// Arguments for getDataController.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_data_controller_args_doc}
class const GetDataControllerArgs({
  /// The name of the data controller
  required final pulumi.Input<String> dataControllerName,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataControllerName': dataControllerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataControllerName: pulumi.decodeInput(
        map['dataControllerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
