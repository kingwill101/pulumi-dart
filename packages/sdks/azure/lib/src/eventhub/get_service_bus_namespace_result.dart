// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServiceBusNamespace.
class const GetServiceBusNamespaceResult({
  /// The capacity of the ServiceBus Namespace.
  final int? capacity,

  /// The primary connection string for the authorization
  /// rule `RootManageSharedAccessKey`.
  final String? defaultPrimaryConnectionString,

  /// The primary access key for the authorization rule `RootManageSharedAccessKey`.
  final String? defaultPrimaryKey,

  /// The secondary connection string for the
  /// authorization rule `RootManageSharedAccessKey`.
  final String? defaultSecondaryConnectionString,

  /// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
  final String? defaultSecondaryKey,

  /// The URL to access the ServiceBus Namespace.
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location of the Resource Group in which the ServiceBus Namespace exists.
  final String? location,
  final String? name,

  /// The messaging partitions of the ServiceBus Namespace.
  final int? premiumMessagingPartitions,
  final String? resourceGroupName,

  /// The Tier used for the ServiceBus Namespace.
  final String? sku,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'defaultPrimaryConnectionString': ?defaultPrimaryConnectionString,
      'defaultPrimaryKey': ?defaultPrimaryKey,
      'defaultSecondaryConnectionString': ?defaultSecondaryConnectionString,
      'defaultSecondaryKey': ?defaultSecondaryKey,
      'endpoint': ?endpoint,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'premiumMessagingPartitions': ?premiumMessagingPartitions,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptional(map['capacity'], pulumi.decodeInt),
      defaultPrimaryConnectionString: pulumi.decodeOptional(
        map['defaultPrimaryConnectionString'],
        pulumi.decodeString,
      ),
      defaultPrimaryKey: pulumi.decodeOptional(
        map['defaultPrimaryKey'],
        pulumi.decodeString,
      ),
      defaultSecondaryConnectionString: pulumi.decodeOptional(
        map['defaultSecondaryConnectionString'],
        pulumi.decodeString,
      ),
      defaultSecondaryKey: pulumi.decodeOptional(
        map['defaultSecondaryKey'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      premiumMessagingPartitions: pulumi.decodeOptional(
        map['premiumMessagingPartitions'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
