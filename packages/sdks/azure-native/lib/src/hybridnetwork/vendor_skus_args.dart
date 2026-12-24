// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_function_template.dart';

/// {@template pulumi_hybridnetwork_vendor_skus_args_doc}
/// The set of arguments for VendorSkus.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_vendor_skus_args_doc}
class const VendorSkusArgs({
  /// The sku deployment mode.
  final pulumi.Input<dynamic>? deploymentMode,

  /// The parameters for the managed application to be supplied by the vendor.
  final pulumi.Input<dynamic>? managedApplicationParameters,

  /// The template for the managed application deployment.
  final pulumi.Input<dynamic>? managedApplicationTemplate,

  /// The template definition of the network function.
  final pulumi.Input<NetworkFunctionTemplate?>? networkFunctionTemplate,

  /// The network function type.
  final pulumi.Input<dynamic>? networkFunctionType,

  /// Indicates if the vendor sku is in preview mode.
  final pulumi.Input<bool?>? preview,

  /// The name of the sku.
  final pulumi.Input<String?>? skuName,

  /// The sku type.
  final pulumi.Input<dynamic>? skuType,

  /// The name of the vendor.
  required final pulumi.Input<String> vendorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentMode': ?deploymentMode,
      'managedApplicationParameters': ?managedApplicationParameters,
      'managedApplicationTemplate': ?managedApplicationTemplate,
      'networkFunctionTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkFunctionTemplate,
            Map<String, dynamic>
          >(networkFunctionTemplate, (value) => value.toMap()),
      'networkFunctionType': ?networkFunctionType,
      'preview': ?preview,
      'skuName': ?skuName,
      'skuType': ?skuType,
      'vendorName': vendorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        (value) => value,
      ),
      managedApplicationParameters: pulumi.decodeOptionalInput(
        map['managedApplicationParameters'],
        (value) => value,
      ),
      managedApplicationTemplate: pulumi.decodeOptionalInput(
        map['managedApplicationTemplate'],
        (value) => value,
      ),
      networkFunctionTemplate: pulumi.decodeOptionalObjectInput(
        map['networkFunctionTemplate'],
        NetworkFunctionTemplate.fromMap,
      ),
      networkFunctionType: pulumi.decodeOptionalInput(
        map['networkFunctionType'],
        (value) => value,
      ),
      preview: pulumi.decodeOptionalInput(map['preview'], pulumi.decodeBool),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      skuType: pulumi.decodeOptionalInput(map['skuType'], (value) => value),
      vendorName: pulumi.decodeInput(map['vendorName'], pulumi.decodeString),
    );
  }
}
