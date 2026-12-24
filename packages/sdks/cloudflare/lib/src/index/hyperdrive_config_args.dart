// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyperdrive_config_caching.dart';
import 'hyperdrive_config_mtls.dart';
import 'hyperdrive_config_origin.dart';

/// {@template pulumi_index_hyperdrive_config_hyperdrive_config_args_doc}
/// The set of arguments for HyperdriveConfig.
/// {@endtemplate}
/// {@macro pulumi_index_hyperdrive_config_hyperdrive_config_args_doc}
class const HyperdriveConfigArgs({
  /// Define configurations using a unique string identifier.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<HyperdriveConfigCaching?>? caching,

  /// Selects a PlanetScale database and provisions credentials managed by Cloudflare when creating a Hyperdrive configuration. The Cloudflare account must already be linked to PlanetScale in the Hyperdrive dashboard. The selection is returned as read-only metadata and cannot be changed with replace or update operations.
  final pulumi.Input<String?>? integration,

  /// mTLS configuration for the origin connection. Cannot be used with VPC Service origins; TLS must be managed on the VPC Service.
  final pulumi.Input<HyperdriveConfigMtls?>? mtls,

  /// The name of the Hyperdrive configuration. Used to identify the configuration in the Cloudflare dashboard and API.
  required final pulumi.Input<String> name,

  /// Combines database connection fields with exactly one supported network location.
  final pulumi.Input<HyperdriveConfigOrigin?>? origin,

  /// The (soft) maximum number of connections the Hyperdrive is allowed to make to the origin database.
  final pulumi.Input<int?>? originConnectionLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'caching':
          ?pulumi.Input.mapOptionalInputValue<
            HyperdriveConfigCaching,
            Map<String, dynamic>
          >(caching, (value) => value.toMap()),
      'integration': ?integration,
      'mtls':
          ?pulumi.Input.mapOptionalInputValue<
            HyperdriveConfigMtls,
            Map<String, dynamic>
          >(mtls, (value) => value.toMap()),
      'name': name,
      'origin':
          ?pulumi.Input.mapOptionalInputValue<
            HyperdriveConfigOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'originConnectionLimit': ?originConnectionLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      caching: pulumi.decodeOptionalObjectInput(
        map['caching'],
        HyperdriveConfigCaching.fromMap,
      ),
      integration: pulumi.decodeOptionalInput(
        map['integration'],
        pulumi.decodeString,
      ),
      mtls: pulumi.decodeOptionalObjectInput(
        map['mtls'],
        HyperdriveConfigMtls.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      origin: pulumi.decodeOptionalObjectInput(
        map['origin'],
        HyperdriveConfigOrigin.fromMap,
      ),
      originConnectionLimit: pulumi.decodeOptionalInput(
        map['originConnectionLimit'],
        pulumi.decodeInt,
      ),
    );
  }
}
