// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_resource_properties.dart';

/// {@template pulumi_providerhub_skus_args_doc}
/// The set of arguments for Skus.
/// {@endtemplate}
/// {@macro pulumi_providerhub_skus_args_doc}
class const SkusArgs({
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
