// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_provider_action.dart';
import 'custom_provider_resource_type.dart';
import 'custom_provider_validation.dart';

/// {@template pulumi_core_custom_provider_custom_provider_args_doc}
/// The set of arguments for CustomProvider.
/// {@endtemplate}
/// {@macro pulumi_core_custom_provider_custom_provider_args_doc}
class const CustomProviderArgs({
  /// Any number of `action` block as defined below. One of `resourceType` or `action` must be specified.
  final pulumi.Input<List<CustomProviderAction>?>? actions,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Custom Provider. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Custom Provider. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Any number of `resourceType` block as defined below. One of `resourceType` or `action` must be specified.
  final pulumi.Input<List<CustomProviderResourceType>?>? resourceTypes,

  /// A mapping of tags to assign to the resource. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Any number of `validation` block as defined below.
  final pulumi.Input<List<CustomProviderValidation>?>? validations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomProviderAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  CustomProviderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'resourceTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomProviderResourceType>,
            List<Map<String, dynamic>>
          >(
            resourceTypes,
            (value) =>
                pulumi.Input.encodeList<
                  CustomProviderResourceType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'validations':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomProviderValidation>,
            List<Map<String, dynamic>>
          >(
            validations,
            (value) =>
                pulumi.Input.encodeList<
                  CustomProviderValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, CustomProviderAction.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) =>
            pulumi.decodeObjectList(value, CustomProviderResourceType.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validations: pulumi.decodeOptionalInput(
        map['validations'],
        (value) =>
            pulumi.decodeObjectList(value, CustomProviderValidation.fromMap),
      ),
    );
  }
}
