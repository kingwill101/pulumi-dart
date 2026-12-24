// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_function_template_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVendorSkus.
class const GetVendorSkusResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The sku deployment mode.
  final String? deploymentMode,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The parameters for the managed application to be supplied by the vendor.
  final dynamic managedApplicationParameters,

  /// The template for the managed application deployment.
  final dynamic managedApplicationTemplate,

  /// The name of the resource
  final String? name,

  /// The template definition of the network function.
  final NetworkFunctionTemplateResponse? networkFunctionTemplate,

  /// The network function type.
  final String? networkFunctionType,

  /// Indicates if the vendor sku is in preview mode.
  final bool? preview,

  /// The provisioning state of the vendor sku sub resource.
  final String? provisioningState,

  /// The sku type.
  final String? skuType,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deploymentMode': ?deploymentMode,
      'id': ?id,
      'managedApplicationParameters': ?managedApplicationParameters,
      'managedApplicationTemplate': ?managedApplicationTemplate,
      'name': ?name,
      'networkFunctionTemplate': ?networkFunctionTemplate?.toMap(),
      'networkFunctionType': ?networkFunctionType,
      'preview': ?preview,
      'provisioningState': ?provisioningState,
      'skuType': ?skuType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deploymentMode: pulumi.decodeOptional(
        map['deploymentMode'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedApplicationParameters: pulumi.decodeOptional(
        map['managedApplicationParameters'],
        (value) => value,
      ),
      managedApplicationTemplate: pulumi.decodeOptional(
        map['managedApplicationTemplate'],
        (value) => value,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkFunctionTemplate: pulumi.decodeNullableObject(
        map['networkFunctionTemplate'],
        NetworkFunctionTemplateResponse.fromMap,
      ),
      networkFunctionType: pulumi.decodeOptional(
        map['networkFunctionType'],
        pulumi.decodeString,
      ),
      preview: pulumi.decodeOptional(map['preview'], pulumi.decodeBool),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      skuType: pulumi.decodeOptional(map['skuType'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
