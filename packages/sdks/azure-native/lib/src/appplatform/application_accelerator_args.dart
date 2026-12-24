// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_appplatform_application_accelerator_args_doc}
/// The set of arguments for ApplicationAccelerator.
/// {@endtemplate}
/// {@macro pulumi_appplatform_application_accelerator_args_doc}
class const ApplicationAcceleratorArgs({
  /// The name of the application accelerator.
  final pulumi.Input<String?>? applicationAcceleratorName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,

  /// Sku of the application accelerator resource
  final pulumi.Input<Sku?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationAcceleratorName': ?applicationAcceleratorName,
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
      applicationAcceleratorName: pulumi.decodeOptionalInput(
        map['applicationAcceleratorName'],
        pulumi.decodeString,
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
