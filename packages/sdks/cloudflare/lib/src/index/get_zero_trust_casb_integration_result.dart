// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_integration_authorization_link.dart';
import 'get_zero_trust_casb_integration_filter.dart';

/// Result data returned by getZeroTrustCasbIntegration.
class const GetZeroTrustCasbIntegrationResult({
  final String? accountId,
  final Map<String, String>? application,

  /// The integration's authentication method.
  final Map<String, String>? authMethod,

  /// Authorization link for the integration.
  final GetZeroTrustCasbIntegrationAuthorizationLink? authorizationLink,

  /// When the integration was created.
  final String? created,

  /// Credentials expiry time.
  final String? credentialsExpiry,

  /// DLP Profiles enabled for the integration.
  final List<String>? dlpProfiles,
  final GetZeroTrustCasbIntegrationFilter? filter,

  /// Health details with remediation hints.
  final List<Map<String, String>>? healthDetails,

  /// Integration ID to look up. Exactly one of `id` or `filter` must be configured.
  final String? id,

  /// Whether the user paused the integration.
  final bool? isPaused,

  /// Last time the integration was hydrated.
  final String? lastHydrated,

  /// Name of the integration.
  final String? name,

  /// Integration status.
  final String? status,

  /// When the integration was last updated.
  final String? updated,

  /// Use cases enabled for the integration.
  final List<Map<String, String>>? useCases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'application': ?application,
      'authMethod': ?authMethod,
      'authorizationLink': ?authorizationLink?.toMap(),
      'created': ?created,
      'credentialsExpiry': ?credentialsExpiry,
      'dlpProfiles': ?dlpProfiles,
      'filter': ?filter?.toMap(),
      'healthDetails': ?healthDetails,
      'id': ?id,
      'isPaused': ?isPaused,
      'lastHydrated': ?lastHydrated,
      'name': ?name,
      'status': ?status,
      'updated': ?updated,
      'useCases': ?useCases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      application: pulumi.decodeOptional(
        map['application'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authMethod: pulumi.decodeOptional(
        map['authMethod'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authorizationLink: pulumi.decodeNullableObject(
        map['authorizationLink'],
        GetZeroTrustCasbIntegrationAuthorizationLink.fromMap,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      credentialsExpiry: pulumi.decodeOptional(
        map['credentialsExpiry'],
        pulumi.decodeString,
      ),
      dlpProfiles: pulumi.decodeOptional(
        map['dlpProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCasbIntegrationFilter.fromMap,
      ),
      healthDetails: pulumi.decodeOptional(
        map['healthDetails'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isPaused: pulumi.decodeOptional(map['isPaused'], pulumi.decodeBool),
      lastHydrated: pulumi.decodeOptional(
        map['lastHydrated'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
      useCases: pulumi.decodeOptional(
        map['useCases'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
