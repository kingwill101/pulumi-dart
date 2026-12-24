// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_authentication_configuration.dart';
import 'get_service_cors_configuration.dart';

/// Result data returned by getService.
class const GetServiceResult({
  final List<String>? accessPolicyObjectIds,

  /// An `authenticationConfiguration` block as defined below.
  final List<GetServiceAuthenticationConfiguration>?
  authenticationConfigurations,

  /// A `corsConfiguration` block as defined below.
  final List<GetServiceCorsConfiguration>? corsConfigurations,

  /// The versionless Key Vault Key ID for CMK encryption of the backing database.
  final String? cosmosdbKeyVaultKeyVersionlessId,

  /// The provisioned throughput for the backing database.
  final int? cosmosdbThroughput,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The type of the service.
  final String? kind,

  /// The Azure Region where the Service is located.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyObjectIds': ?accessPolicyObjectIds,
      'authenticationConfigurations': ?switch (authenticationConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceAuthenticationConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'corsConfigurations': ?switch (corsConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceCorsConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cosmosdbKeyVaultKeyVersionlessId': ?cosmosdbKeyVaultKeyVersionlessId,
      'cosmosdbThroughput': ?cosmosdbThroughput,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyObjectIds: pulumi.decodeOptional(
        map['accessPolicyObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationConfigurations: pulumi.decodeOptional(
        map['authenticationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAuthenticationConfiguration.fromMap,
        ),
      ),
      corsConfigurations: pulumi.decodeOptional(
        map['corsConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceCorsConfiguration.fromMap),
      ),
      cosmosdbKeyVaultKeyVersionlessId: pulumi.decodeOptional(
        map['cosmosdbKeyVaultKeyVersionlessId'],
        pulumi.decodeString,
      ),
      cosmosdbThroughput: pulumi.decodeOptional(
        map['cosmosdbThroughput'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
