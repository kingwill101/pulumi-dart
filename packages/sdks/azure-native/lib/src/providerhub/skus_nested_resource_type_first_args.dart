// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_resource_properties.dart';

/// {@template pulumi_providerhub_skus_nested_resource_type_first_args_doc}
/// The set of arguments for SkusNestedResourceTypeFirst.
/// {@endtemplate}
/// {@macro pulumi_providerhub_skus_nested_resource_type_first_args_doc}
class const SkusNestedResourceTypeFirstArgs({
  /// The first child resource type.
  required final pulumi.Input<String> nestedResourceTypeFirst,
  final pulumi.Input<SkuResourceProperties?>? properties,

  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,

  /// The resource type.
  required final pulumi.Input<String> resourceType,

  /// The SKU.
  final pulumi.Input<String?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nestedResourceTypeFirst': nestedResourceTypeFirst,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SkuResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerNamespace': providerNamespace,
      'resourceType': resourceType,
      'sku': ?sku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nestedResourceTypeFirst: pulumi.decodeInput(
        map['nestedResourceTypeFirst'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SkuResourceProperties.fromMap,
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
    );
  }
}
