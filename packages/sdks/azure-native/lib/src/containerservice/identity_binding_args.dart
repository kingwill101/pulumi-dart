// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_binding_properties.dart';

/// {@template pulumi_containerservice_identity_binding_args_doc}
/// The set of arguments for IdentityBinding.
/// {@endtemplate}
/// {@macro pulumi_containerservice_identity_binding_args_doc}
class const IdentityBindingArgs({
  /// The name of the identity binding.
  final pulumi.Input<String?>? identityBindingName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<IdentityBindingProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityBindingName': ?identityBindingName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityBindingProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityBindingName: pulumi.decodeOptionalInput(
        map['identityBindingName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        IdentityBindingProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
