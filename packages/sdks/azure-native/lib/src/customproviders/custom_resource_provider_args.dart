// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rpaction_route_definition.dart';
import 'custom_rpresource_type_route_definition.dart';
import 'custom_rpvalidations.dart';

/// {@template pulumi_customproviders_custom_resource_provider_args_doc}
/// The set of arguments for CustomResourceProvider.
/// {@endtemplate}
/// {@macro pulumi_customproviders_custom_resource_provider_args_doc}
class const CustomResourceProviderArgs({
  /// A list of actions that the custom resource provider implements.
  final pulumi.Input<List<CustomRPActionRouteDefinition>?>? actions,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource provider.
  final pulumi.Input<String?>? resourceProviderName,

  /// A list of resource types that the custom resource provider implements.
  final pulumi.Input<List<CustomRPResourceTypeRouteDefinition>?>? resourceTypes,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of validations to run on the custom resource provider's requests.
  final pulumi.Input<List<CustomRPValidations>?>? validations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomRPActionRouteDefinition>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  CustomRPActionRouteDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'resourceProviderName': ?resourceProviderName,
      'resourceTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomRPResourceTypeRouteDefinition>,
            List<Map<String, dynamic>>
          >(
            resourceTypes,
            (value) =>
                pulumi.Input.encodeList<
                  CustomRPResourceTypeRouteDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'validations':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomRPValidations>,
            List<Map<String, dynamic>>
          >(
            validations,
            (value) =>
                pulumi.Input.encodeList<
                  CustomRPValidations,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRPActionRouteDefinition.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceProviderName: pulumi.decodeOptionalInput(
        map['resourceProviderName'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRPResourceTypeRouteDefinition.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validations: pulumi.decodeOptionalInput(
        map['validations'],
        (value) => pulumi.decodeObjectList(value, CustomRPValidations.fromMap),
      ),
    );
  }
}
