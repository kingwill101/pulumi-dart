// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_sap_virtual_instance_invoke_sizing_recommendations_args_doc}
/// Arguments for getSapVirtualInstanceInvokeSizingRecommendations.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_sap_virtual_instance_invoke_sizing_recommendations_args_doc}
class const GetSapVirtualInstanceInvokeSizingRecommendationsArgs({
  /// The geo-location where the resource is to be created.
  required final pulumi.Input<String> appLocation,

  /// The database type.
  required final pulumi.Input<dynamic> databaseType,

  /// The database memory configuration.
  required final pulumi.Input<double> dbMemory,

  /// The DB scale method.
  final pulumi.Input<dynamic>? dbScaleMethod,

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

  /// The SAP Application Performance Standard measurement.
  required final pulumi.Input<double> saps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': appLocation,
      'databaseType': databaseType,
      'dbMemory': dbMemory,
      'dbScaleMethod': ?dbScaleMethod,
      'deploymentType': deploymentType,
      'environment': environment,
      'highAvailabilityType': ?highAvailabilityType,
      'location': location,
      'sapProduct': sapProduct,
      'saps': saps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeInput(map['appLocation'], pulumi.decodeString),
      databaseType: pulumi.decodeInput(map['databaseType'], (value) => value),
      dbMemory: pulumi.decodeInput(map['dbMemory'], pulumi.decodeNumber),
      dbScaleMethod: pulumi.decodeOptionalInput(
        map['dbScaleMethod'],
        (value) => value,
      ),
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
      saps: pulumi.decodeInput(map['saps'], pulumi.decodeNumber),
    );
  }
}
