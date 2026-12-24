// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_identity.dart';
import 'get_service_query_key.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// Describes whether the search service is compliant or not with respect to having non-customer encrypted resources. If a service has more than one non-customer encrypted resource and `Enforcement` is `enabled` then the service will be marked as `NonCompliant`. If all the resources are customer encrypted, then the service will be marked as `Compliant`.
  final String? customerManagedKeyEncryptionComplianceStatus,

  /// The endpoint used to connect to this Search Service.
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetServiceIdentity>? identities,

  /// The name of this Query Key.
  final String? name,

  /// The number of partitions which have been created.
  final int? partitionCount,

  /// The Primary Key used for Search Service Administration.
  final String? primaryKey,

  /// Whether or not public network access is enabled for this resource.
  final bool? publicNetworkAccessEnabled,

  /// A `queryKeys` block as defined below.
  final List<GetServiceQueryKey>? queryKeys,

  /// The number of replica's which have been created.
  final int? replicaCount,
  final String? resourceGroupName,

  /// The Secondary Key used for Search Service Administration.
  final String? secondaryKey,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeyEncryptionComplianceStatus':
          ?customerManagedKeyEncryptionComplianceStatus,
      'endpoint': ?endpoint,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'partitionCount': ?partitionCount,
      'primaryKey': ?primaryKey,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'queryKeys': ?switch (queryKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceQueryKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'replicaCount': ?replicaCount,
      'resourceGroupName': ?resourceGroupName,
      'secondaryKey': ?secondaryKey,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeyEncryptionComplianceStatus: pulumi.decodeOptional(
        map['customerManagedKeyEncryptionComplianceStatus'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetServiceIdentity.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptional(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      queryKeys: pulumi.decodeOptional(
        map['queryKeys'],
        (value) => pulumi.decodeObjectList(value, GetServiceQueryKey.fromMap),
      ),
      replicaCount: pulumi.decodeOptional(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
