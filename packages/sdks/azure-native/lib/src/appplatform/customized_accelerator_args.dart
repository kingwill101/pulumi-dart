// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customized_accelerator_properties.dart';
import 'sku.dart';

/// {@template pulumi_appplatform_customized_accelerator_args_doc}
/// The set of arguments for CustomizedAccelerator.
/// {@endtemplate}
/// {@macro pulumi_appplatform_customized_accelerator_args_doc}
class const CustomizedAcceleratorArgs({
  /// The name of the application accelerator.
  required final pulumi.Input<String> applicationAcceleratorName,

  /// The name of the customized accelerator.
  final pulumi.Input<String?>? customizedAcceleratorName,

  /// Customized accelerator properties payload
  final pulumi.Input<CustomizedAcceleratorProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,

  /// Sku of the customized accelerator resource
  final pulumi.Input<Sku?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationAcceleratorName': applicationAcceleratorName,
      'customizedAcceleratorName': ?customizedAcceleratorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CustomizedAcceleratorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationAcceleratorName: pulumi.decodeInput(
        map['applicationAcceleratorName'],
        pulumi.decodeString,
      ),
      customizedAcceleratorName: pulumi.decodeOptionalInput(
        map['customizedAcceleratorName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CustomizedAcceleratorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
    );
  }
}
