// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_agfoodplatform_get_data_connector_args_doc}
/// Arguments for getDataConnector.
/// {@endtemplate}
/// {@macro pulumi_agfoodplatform_get_data_connector_args_doc}
class const GetDataConnectorArgs({
  /// Connector name.
  required final pulumi.Input<String> dataConnectorName,

  /// DataManagerForAgriculture resource name.
  required final pulumi.Input<String> dataManagerForAgricultureResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorName': dataConnectorName,
      'dataManagerForAgricultureResourceName':
          dataManagerForAgricultureResourceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectorName: pulumi.decodeInput(
        map['dataConnectorName'],
        pulumi.decodeString,
      ),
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
