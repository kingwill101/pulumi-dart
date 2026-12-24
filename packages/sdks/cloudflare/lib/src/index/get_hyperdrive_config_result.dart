// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hyperdrive_config_caching.dart';
import 'get_hyperdrive_config_integration.dart';
import 'get_hyperdrive_config_mtls.dart';
import 'get_hyperdrive_config_origin.dart';

/// Result data returned by getHyperdriveConfig.
class const GetHyperdriveConfigResult({
  /// Define configurations using a unique string identifier.
  final String? accountId,
  final GetHyperdriveConfigCaching? caching,

  /// Defines the creation time of the Hyperdrive configuration.
  final String? createdOn,

  /// Define configurations using a unique string identifier.
  final String? hyperdriveId,

  /// Define configurations using a unique string identifier.
  final String? id,

  /// Selects a PlanetScale database and provisions credentials managed by Cloudflare when creating a Hyperdrive configuration. The Cloudflare account must already be linked to PlanetScale in the Hyperdrive dashboard. The selection is returned as read-only metadata and cannot be changed with replace or update operations.
  final GetHyperdriveConfigIntegration? integration,

  /// Defines the last modified time of the Hyperdrive configuration.
  final String? modifiedOn,

  /// mTLS configuration for the origin connection. Cannot be used with VPC Service origins; TLS must be managed on the VPC Service.
  final GetHyperdriveConfigMtls? mtls,

  /// The name of the Hyperdrive configuration. Used to identify the configuration in the Cloudflare dashboard and API.
  final String? name,

  /// Combines database connection fields with exactly one supported network location.
  final GetHyperdriveConfigOrigin? origin,

  /// The (soft) maximum number of connections the Hyperdrive is allowed to make to the origin database.
  final int? originConnectionLimit,
  final String? restartedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'caching': ?caching?.toMap(),
      'createdOn': ?createdOn,
      'hyperdriveId': ?hyperdriveId,
      'id': ?id,
      'integration': ?integration?.toMap(),
      'modifiedOn': ?modifiedOn,
      'mtls': ?mtls?.toMap(),
      'name': ?name,
      'origin': ?origin?.toMap(),
      'originConnectionLimit': ?originConnectionLimit,
      'restartedOn': ?restartedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      caching: pulumi.decodeNullableObject(
        map['caching'],
        GetHyperdriveConfigCaching.fromMap,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      hyperdriveId: pulumi.decodeOptional(
        map['hyperdriveId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      integration: pulumi.decodeNullableObject(
        map['integration'],
        GetHyperdriveConfigIntegration.fromMap,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      mtls: pulumi.decodeNullableObject(
        map['mtls'],
        GetHyperdriveConfigMtls.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      origin: pulumi.decodeNullableObject(
        map['origin'],
        GetHyperdriveConfigOrigin.fromMap,
      ),
      originConnectionLimit: pulumi.decodeOptional(
        map['originConnectionLimit'],
        pulumi.decodeInt,
      ),
      restartedOn: pulumi.decodeOptional(
        map['restartedOn'],
        pulumi.decodeString,
      ),
    );
  }
}
