// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Fleet tier properties.
class const FleetTierPropertiesResponse({
  /// Capacity of provisioned resources in the tier, in units matching the specified service tier, for example vCore for GeneralPurpose.
  final pulumi.Input<int?>? capacity,

  /// Maximum allocated capacity per database, in units matching the specified service tier.
  final pulumi.Input<double?>? databaseCapacityMax,

  /// Minimum allocated capacity per database, in units matching the specified service tier.
  final pulumi.Input<double?>? databaseCapacityMin,

  /// Maximum database size in Gb.
  final pulumi.Input<int?>? databaseSizeGbMax,

  /// If true, tier is disabled.
  required final pulumi.Input<bool> disabled,

  /// Family of provisioned resources, for example Gen5.
  final pulumi.Input<String?>? family,

  /// Number of high availability replicas for databases in this tier.
  final pulumi.Input<int?>? highAvailabilityReplicaCount,

  /// Maximum number of databases per pool.
  final pulumi.Input<int?>? poolNumOfDatabasesMax,

  /// If true, databases are pooled.
  final pulumi.Input<bool?>? pooled,

  /// Provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// If true, serverless resources are provisioned in the tier.
  final pulumi.Input<bool?>? serverless,

  /// Service tier of provisioned resources. Supported values: GeneralPurpose, Hyperscale.
  final pulumi.Input<String?>? serviceTier,

  /// Enable zone redundancy for all databases in this tier.
  final pulumi.Input<String?>? zoneRedundancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'databaseCapacityMax': ?databaseCapacityMax,
      'databaseCapacityMin': ?databaseCapacityMin,
      'databaseSizeGbMax': ?databaseSizeGbMax,
      'disabled': disabled,
      'family': ?family,
      'highAvailabilityReplicaCount': ?highAvailabilityReplicaCount,
      'poolNumOfDatabasesMax': ?poolNumOfDatabasesMax,
      'pooled': ?pooled,
      'provisioningState': provisioningState,
      'serverless': ?serverless,
      'serviceTier': ?serviceTier,
      'zoneRedundancy': ?zoneRedundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      databaseCapacityMax: pulumi.decodeOptionalInput(
        map['databaseCapacityMax'],
        pulumi.decodeNumber,
      ),
      databaseCapacityMin: pulumi.decodeOptionalInput(
        map['databaseCapacityMin'],
        pulumi.decodeNumber,
      ),
      databaseSizeGbMax: pulumi.decodeOptionalInput(
        map['databaseSizeGbMax'],
        pulumi.decodeInt,
      ),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      highAvailabilityReplicaCount: pulumi.decodeOptionalInput(
        map['highAvailabilityReplicaCount'],
        pulumi.decodeInt,
      ),
      poolNumOfDatabasesMax: pulumi.decodeOptionalInput(
        map['poolNumOfDatabasesMax'],
        pulumi.decodeInt,
      ),
      pooled: pulumi.decodeOptionalInput(map['pooled'], pulumi.decodeBool),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serverless: pulumi.decodeOptionalInput(
        map['serverless'],
        pulumi.decodeBool,
      ),
      serviceTier: pulumi.decodeOptionalInput(
        map['serviceTier'],
        pulumi.decodeString,
      ),
      zoneRedundancy: pulumi.decodeOptionalInput(
        map['zoneRedundancy'],
        pulumi.decodeString,
      ),
    );
  }
}
