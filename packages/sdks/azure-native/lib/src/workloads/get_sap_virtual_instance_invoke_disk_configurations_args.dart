// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_sap_virtual_instance_invoke_disk_configurations_args_doc}
/// Arguments for getSapVirtualInstanceInvokeDiskConfigurations.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_sap_virtual_instance_invoke_disk_configurations_args_doc}
class const GetSapVirtualInstanceInvokeDiskConfigurationsArgs({
  /// The geo-location where the SAP resources will be created.
  required final pulumi.Input<String> appLocation,

  /// The database type. Eg: HANA, DB2, etc
  required final pulumi.Input<dynamic> databaseType,

  /// The VM SKU for database instance.
  required final pulumi.Input<String> dbVmSku,

  /// The deployment type. Eg: SingleServer/ThreeTier
  required final pulumi.Input<dynamic> deploymentType,

  /// Defines the environment type - Production/Non Production.
  required final pulumi.Input<dynamic> environment,

  /// The name of the Azure region.
  required final pulumi.Input<String> location,

  /// Defines the SAP Product type.
  required final pulumi.Input<dynamic> sapProduct,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': appLocation,
      'databaseType': databaseType,
      'dbVmSku': dbVmSku,
      'deploymentType': deploymentType,
      'environment': environment,
      'location': location,
      'sapProduct': sapProduct,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeInput(map['appLocation'], pulumi.decodeString),
      databaseType: pulumi.decodeInput(map['databaseType'], (value) => value),
      dbVmSku: pulumi.decodeInput(map['dbVmSku'], pulumi.decodeString),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        (value) => value,
      ),
      environment: pulumi.decodeInput(map['environment'], (value) => value),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      sapProduct: pulumi.decodeInput(map['sapProduct'], (value) => value),
    );
  }
}
