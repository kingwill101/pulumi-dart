// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binding_resource_properties.dart';

/// {@template pulumi_appplatform_binding_args_doc}
/// The set of arguments for Binding.
/// {@endtemplate}
/// {@macro pulumi_appplatform_binding_args_doc}
class const BindingArgs({
  /// The name of the App resource.
  required final pulumi.Input<String> appName,

  /// The name of the Binding resource.
  final pulumi.Input<String?>? bindingName,

  /// Properties of the Binding resource
  final pulumi.Input<BindingResourceProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': appName,
      'bindingName': ?bindingName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BindingResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      bindingName: pulumi.decodeOptionalInput(
        map['bindingName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BindingResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
