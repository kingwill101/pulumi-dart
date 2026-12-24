// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_sap_virtual_instance_invoke_availability_zone_details_args_doc}
/// Arguments for getSapVirtualInstanceInvokeAvailabilityZoneDetails.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_sap_virtual_instance_invoke_availability_zone_details_args_doc}
class const GetSapVirtualInstanceInvokeAvailabilityZoneDetailsArgs({
  /// The geo-location where the SAP resources will be created.
  required final pulumi.Input<String> appLocation,

  /// The database type. Eg: HANA, DB2, etc
  required final pulumi.Input<dynamic> databaseType,

  /// The name of the Azure region.
  required final pulumi.Input<String> location,

  /// Defines the SAP Product type.
  required final pulumi.Input<dynamic> sapProduct,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': appLocation,
      'databaseType': databaseType,
      'location': location,
      'sapProduct': sapProduct,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeInput(map['appLocation'], pulumi.decodeString),
      databaseType: pulumi.decodeInput(map['databaseType'], (value) => value),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      sapProduct: pulumi.decodeInput(map['sapProduct'], (value) => value),
    );
  }
}
