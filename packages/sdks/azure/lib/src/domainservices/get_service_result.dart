// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_notification.dart';
import 'get_service_replica_set.dart';
import 'get_service_secure_ldap.dart';
import 'get_service_security.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// A unique ID for the managed domain deployment.
  final String? deploymentId,

  /// The forest type used by the managed domain. One of `ResourceTrusting`, for a _Resource Forest_, or blank, for a _User Forest_.
  final String? domainConfigurationType,

  /// The Active Directory domain of the Domain Service. See [official documentation](https://docs.microsoft.com/azure/active-directory-domain-services/tutorial-create-instance#create-a-managed-domain) for constraints and recommendations.
  final String? domainName,

  /// Whether group-based filtered sync (also called scoped synchronisation) is enabled.
  final bool? filteredSyncEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure location in which the replica set resides.
  final String? location,
  final String? name,

  /// A `notifications` block as defined below.
  final List<GetServiceNotification>? notifications,

  /// One or more `replicaSet` blocks as defined below.
  final List<GetServiceReplicaSet>? replicaSets,
  final String? resourceGroupName,
  final String? resourceId,

  /// A `secureLdap` block as defined below.
  final List<GetServiceSecureLdap>? secureLdaps,

  /// A `security` block as defined below.
  final List<GetServiceSecurity>? securities,

  /// The SKU of the Domain Service resource. One of `Standard`, `Enterprise` or `Premium`.
  final String? sku,
  final String? syncOwner,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,
  final String? tenantId,
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'domainConfigurationType': ?domainConfigurationType,
      'domainName': ?domainName,
      'filteredSyncEnabled': ?filteredSyncEnabled,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'notifications': ?switch (notifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceNotification, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'replicaSets': ?switch (replicaSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceReplicaSet, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGroupName': ?resourceGroupName,
      'resourceId': ?resourceId,
      'secureLdaps': ?switch (secureLdaps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceSecureLdap, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'securities': ?switch (securities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceSecurity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sku': ?sku,
      'syncOwner': ?syncOwner,
      'tags': ?tags,
      'tenantId': ?tenantId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      domainConfigurationType: pulumi.decodeOptional(
        map['domainConfigurationType'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      filteredSyncEnabled: pulumi.decodeOptional(
        map['filteredSyncEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptional(
        map['notifications'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceNotification.fromMap),
      ),
      replicaSets: pulumi.decodeOptional(
        map['replicaSets'],
        (value) => pulumi.decodeObjectList(value, GetServiceReplicaSet.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      secureLdaps: pulumi.decodeOptional(
        map['secureLdaps'],
        (value) => pulumi.decodeObjectList(value, GetServiceSecureLdap.fromMap),
      ),
      securities: pulumi.decodeOptional(
        map['securities'],
        (value) => pulumi.decodeObjectList(value, GetServiceSecurity.fromMap),
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      syncOwner: pulumi.decodeOptional(map['syncOwner'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
