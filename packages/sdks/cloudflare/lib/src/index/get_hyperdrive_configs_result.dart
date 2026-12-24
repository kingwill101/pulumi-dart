// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hyperdrive_configs_result_caching.dart';
import 'get_hyperdrive_configs_result_integration.dart';
import 'get_hyperdrive_configs_result_mtls.dart';
import 'get_hyperdrive_configs_result_origin.dart';

class const GetHyperdriveConfigsResult({
  required final pulumi.Input<GetHyperdriveConfigsResultCaching> caching,

  /// Defines the creation time of the Hyperdrive configuration.
  required final pulumi.Input<String> createdOn,

  /// Define configurations using a unique string identifier.
  required final pulumi.Input<String> id,

  /// Selects a PlanetScale database and provisions credentials managed by Cloudflare when creating a Hyperdrive configuration. The Cloudflare account must already be linked to PlanetScale in the Hyperdrive dashboard. The selection is returned as read-only metadata and cannot be changed with replace or update operations.
  required final pulumi.Input<GetHyperdriveConfigsResultIntegration>
  integration,

  /// Defines the last modified time of the Hyperdrive configuration.
  required final pulumi.Input<String> modifiedOn,

  /// mTLS configuration for the origin connection. Cannot be used with VPC Service origins; TLS must be managed on the VPC Service.
  required final pulumi.Input<GetHyperdriveConfigsResultMtls> mtls,

  /// The name of the Hyperdrive configuration. Used to identify the configuration in the Cloudflare dashboard and API.
  required final pulumi.Input<String> name,

  /// Combines database connection fields with exactly one supported network location.
  required final pulumi.Input<GetHyperdriveConfigsResultOrigin> origin,

  /// The (soft) maximum number of connections the Hyperdrive is allowed to make to the origin database.
  required final pulumi.Input<int> originConnectionLimit,

  /// Defines the last time the Hyperdrive connection pool was explicitly restarted via the restart endpoint. Omitted if the pool has never been explicitly restarted.
  required final pulumi.Input<String> restartedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching':
          pulumi.Input.mapInputValue<
            GetHyperdriveConfigsResultCaching,
            Map<String, dynamic>
          >(caching, (value) => value.toMap()),
      'createdOn': createdOn,
      'id': id,
      'integration':
          pulumi.Input.mapInputValue<
            GetHyperdriveConfigsResultIntegration,
            Map<String, dynamic>
          >(integration, (value) => value.toMap()),
      'modifiedOn': modifiedOn,
      'mtls':
          pulumi.Input.mapInputValue<
            GetHyperdriveConfigsResultMtls,
            Map<String, dynamic>
          >(mtls, (value) => value.toMap()),
      'name': name,
      'origin':
          pulumi.Input.mapInputValue<
            GetHyperdriveConfigsResultOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'originConnectionLimit': originConnectionLimit,
      'restartedOn': restartedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeObjectInput(
        map['caching'],
        GetHyperdriveConfigsResultCaching.fromMap,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      integration: pulumi.decodeObjectInput(
        map['integration'],
        GetHyperdriveConfigsResultIntegration.fromMap,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      mtls: pulumi.decodeObjectInput(
        map['mtls'],
        GetHyperdriveConfigsResultMtls.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      origin: pulumi.decodeObjectInput(
        map['origin'],
        GetHyperdriveConfigsResultOrigin.fromMap,
      ),
      originConnectionLimit: pulumi.decodeInput(
        map['originConnectionLimit'],
        pulumi.decodeInt,
      ),
      restartedOn: pulumi.decodeInput(map['restartedOn'], pulumi.decodeString),
    );
  }
}
