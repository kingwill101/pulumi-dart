// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyperdrive_config_caching.dart';
import 'hyperdrive_config_mtls.dart';
import 'hyperdrive_config_origin.dart';

/// Input properties used for looking up and filtering HyperdriveConfig resources.
class const HyperdriveConfigState({
  /// Define configurations using a unique string identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<HyperdriveConfigCaching?>? caching,

  /// Defines the creation time of the Hyperdrive configuration.
  final pulumi.Input<String?>? createdOn,

  /// Selects a PlanetScale database and provisions credentials managed by Cloudflare when creating a Hyperdrive configuration. The Cloudflare account must already be linked to PlanetScale in the Hyperdrive dashboard. The selection is returned as read-only metadata and cannot be changed with replace or update operations.
  final pulumi.Input<String?>? integration,

  /// Defines the last modified time of the Hyperdrive configuration.
  final pulumi.Input<String?>? modifiedOn,

  /// mTLS configuration for the origin connection. Cannot be used with VPC Service origins; TLS must be managed on the VPC Service.
  final pulumi.Input<HyperdriveConfigMtls?>? mtls,

  /// The name of the Hyperdrive configuration. Used to identify the configuration in the Cloudflare dashboard and API.
  final pulumi.Input<String?>? name,

  /// Combines database connection fields with exactly one supported network location.
  final pulumi.Input<HyperdriveConfigOrigin?>? origin,

  /// The (soft) maximum number of connections the Hyperdrive is allowed to make to the origin database.
  final pulumi.Input<int?>? originConnectionLimit,

  /// Defines the last time the Hyperdrive connection pool was explicitly restarted via the restart endpoint. Omitted if the pool has never been explicitly restarted.
  final pulumi.Input<String?>? restartedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'caching':
          ?pulumi.Input.mapOptionalInputValue<
            HyperdriveConfigCaching,
            Map<String, dynamic>
          >(caching, (value) => value.toMap()),
      'createdOn': ?createdOn,
      'integration': ?integration,
      'modifiedOn': ?modifiedOn,
      'mtls':
          ?pulumi.Input.mapOptionalInputValue<
            HyperdriveConfigMtls,
            Map<String, dynamic>
          >(mtls, (value) => value.toMap()),
      'name': ?name,
      'origin':
          ?pulumi.Input.mapOptionalInputValue<
            HyperdriveConfigOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'originConnectionLimit': ?originConnectionLimit,
      'restartedOn': ?restartedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      caching: pulumi.decodeOptionalObjectInput(
        map['caching'],
        HyperdriveConfigCaching.fromMap,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      integration: pulumi.decodeOptionalInput(
        map['integration'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      mtls: pulumi.decodeOptionalObjectInput(
        map['mtls'],
        HyperdriveConfigMtls.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      origin: pulumi.decodeOptionalObjectInput(
        map['origin'],
        HyperdriveConfigOrigin.fromMap,
      ),
      originConnectionLimit: pulumi.decodeOptionalInput(
        map['originConnectionLimit'],
        pulumi.decodeInt,
      ),
      restartedOn: pulumi.decodeOptionalInput(
        map['restartedOn'],
        pulumi.decodeString,
      ),
    );
  }
}
