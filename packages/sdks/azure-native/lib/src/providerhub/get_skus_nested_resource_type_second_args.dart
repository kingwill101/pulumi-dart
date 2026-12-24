// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providerhub_get_skus_nested_resource_type_second_args_doc}
/// Arguments for getSkusNestedResourceTypeSecond.
/// {@endtemplate}
/// {@macro pulumi_providerhub_get_skus_nested_resource_type_second_args_doc}
class const GetSkusNestedResourceTypeSecondArgs({
  /// The first child resource type.
  required final pulumi.Input<String> nestedResourceTypeFirst,

  /// The second child resource type.
  required final pulumi.Input<String> nestedResourceTypeSecond,

  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,

  /// The resource type.
  required final pulumi.Input<String> resourceType,

  /// The SKU.
  required final pulumi.Input<String> sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nestedResourceTypeFirst': nestedResourceTypeFirst,
      'nestedResourceTypeSecond': nestedResourceTypeSecond,
      'providerNamespace': providerNamespace,
      'resourceType': resourceType,
      'sku': sku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nestedResourceTypeFirst: pulumi.decodeInput(
        map['nestedResourceTypeFirst'],
        pulumi.decodeString,
      ),
      nestedResourceTypeSecond: pulumi.decodeInput(
        map['nestedResourceTypeSecond'],
        pulumi.decodeString,
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
    );
  }
}
