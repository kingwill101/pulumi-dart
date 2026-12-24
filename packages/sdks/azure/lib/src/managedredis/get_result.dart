// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_customer_managed_key.dart';
import 'get_default_database.dart';
import 'get_identity.dart';

/// Result data returned by get.
class const GetResult({
  /// A `customerManagedKey` block as defined below.
  final List<GetCustomerManagedKey>? customerManagedKeys,

  /// A `defaultDatabase` block as defined below.
  final List<GetDefaultDatabase>? defaultDatabases,

  /// Whether high availability is enabled for the Managed Redis instance.
  final bool? highAvailabilityEnabled,

  /// The DNS hostname of the Managed Redis instance.
  final String? hostname,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetIdentity>? identities,

  /// The Azure Region where the Managed Redis instance exists.
  final String? location,

  /// The name of the Redis module.
  final String? name,

  /// The public network access setting for the Managed Redis instance.
  final String? publicNetworkAccess,
  final String? resourceGroupName,

  /// The SKU name of the Managed Redis instance.
  final String? skuName,

  /// A mapping of tags assigned to the Managed Redis instance.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeys': ?switch (customerManagedKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCustomerManagedKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'defaultDatabases': ?switch (defaultDatabases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDefaultDatabase, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'highAvailabilityEnabled': ?highAvailabilityEnabled,
      'hostname': ?hostname,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeys: pulumi.decodeOptional(
        map['customerManagedKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetCustomerManagedKey.fromMap),
      ),
      defaultDatabases: pulumi.decodeOptional(
        map['defaultDatabases'],
        (value) => pulumi.decodeObjectList(value, GetDefaultDatabase.fromMap),
      ),
      highAvailabilityEnabled: pulumi.decodeOptional(
        map['highAvailabilityEnabled'],
        pulumi.decodeBool,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
