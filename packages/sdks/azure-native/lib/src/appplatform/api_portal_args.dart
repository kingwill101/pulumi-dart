// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_portal_properties.dart';
import 'sku.dart';

/// {@template pulumi_appplatform_api_portal_args_doc}
/// The set of arguments for ApiPortal.
/// {@endtemplate}
/// {@macro pulumi_appplatform_api_portal_args_doc}
class const ApiPortalArgs({
  /// The name of API portal.
  final pulumi.Input<String?>? apiPortalName,

  /// API portal properties payload
  final pulumi.Input<ApiPortalProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,

  /// Sku of the API portal resource
  final pulumi.Input<Sku?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiPortalName': ?apiPortalName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ApiPortalProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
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
      apiPortalName: pulumi.decodeOptionalInput(
        map['apiPortalName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ApiPortalProperties.fromMap,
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
