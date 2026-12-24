// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_sap_virtual_instance_invoke_sap_supported_sku_args_doc}
/// Arguments for getSapVirtualInstanceInvokeSapSupportedSku.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_sap_virtual_instance_invoke_sap_supported_sku_args_doc}
class const GetSapVirtualInstanceInvokeSapSupportedSkuArgs({
  /// The geo-location where the resource is to be created.
  required final pulumi.Input<String> appLocation,

  /// The database type. Eg: HANA, DB2, etc
  required final pulumi.Input<dynamic> databaseType,

  /// The deployment type. Eg: SingleServer/ThreeTier
  required final pulumi.Input<dynamic> deploymentType,

  /// Defines the environment type - Production/Non Production.
  required final pulumi.Input<dynamic> environment,

  /// The high availability type.
  final pulumi.Input<dynamic>? highAvailabilityType,

  /// The name of the Azure region.
  required final pulumi.Input<String> location,

  /// Defines the SAP Product type.
  required final pulumi.Input<dynamic> sapProduct,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': appLocation,
      'databaseType': databaseType,
      'deploymentType': deploymentType,
      'environment': environment,
      'highAvailabilityType': ?highAvailabilityType,
      'location': location,
      'sapProduct': sapProduct,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeInput(map['appLocation'], pulumi.decodeString),
      databaseType: pulumi.decodeInput(map['databaseType'], (value) => value),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        (value) => value,
      ),
      environment: pulumi.decodeInput(map['environment'], (value) => value),
      highAvailabilityType: pulumi.decodeOptionalInput(
        map['highAvailabilityType'],
        (value) => value,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      sapProduct: pulumi.decodeInput(map['sapProduct'], (value) => value),
    );
  }
}
