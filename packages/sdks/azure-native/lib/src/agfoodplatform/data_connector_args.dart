// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connector_properties.dart';

/// {@template pulumi_agfoodplatform_data_connector_args_doc}
/// The set of arguments for DataConnector.
/// {@endtemplate}
/// {@macro pulumi_agfoodplatform_data_connector_args_doc}
class const DataConnectorArgs({
  /// Connector name.
  final pulumi.Input<String?>? dataConnectorName,

  /// DataManagerForAgriculture resource name.
  required final pulumi.Input<String> dataManagerForAgricultureResourceName,

  /// DataConnector Properties.
  required final pulumi.Input<DataConnectorProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorName': ?dataConnectorName,
      'dataManagerForAgricultureResourceName':
          dataManagerForAgricultureResourceName,
      'properties':
          pulumi.Input.mapInputValue<
            DataConnectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectorName: pulumi.decodeOptionalInput(
        map['dataConnectorName'],
        pulumi.decodeString,
      ),
      dataManagerForAgricultureResourceName: pulumi.decodeInput(
        map['dataManagerForAgricultureResourceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        DataConnectorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
