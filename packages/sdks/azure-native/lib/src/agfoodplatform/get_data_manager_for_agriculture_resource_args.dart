// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_agfoodplatform_get_data_manager_for_agriculture_resource_args_doc}
/// Arguments for getDataManagerForAgricultureResource.
/// {@endtemplate}
/// {@macro pulumi_agfoodplatform_get_data_manager_for_agriculture_resource_args_doc}
class const GetDataManagerForAgricultureResourceArgs({
  /// DataManagerForAgriculture resource name.
  required final pulumi.Input<String> dataManagerForAgricultureResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataManagerForAgricultureResourceName':
          dataManagerForAgricultureResourceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataManagerForAgricultureResourceName: pulumi.decodeInput(
        map['dataManagerForAgricultureResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
