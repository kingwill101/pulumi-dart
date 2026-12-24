// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEventhubNamespace.
class const GetEventhubNamespaceResult({
  /// Is Auto Inflate enabled for the EventHub Namespace?
  final bool? autoInflateEnabled,

  /// The Capacity / Throughput Units for a `Standard` SKU namespace.
  final int? capacity,

  /// The ID of the EventHub Dedicated Cluster where this Namespace exists.
  final String? dedicatedClusterId,

  /// The primary connection string for the authorization
  /// rule `RootManageSharedAccessKey`.
  final String? defaultPrimaryConnectionString,

  /// The alias of the primary connection string for the authorization
  /// rule `RootManageSharedAccessKey`.
  final String? defaultPrimaryConnectionStringAlias,

  /// The primary access key for the authorization rule `RootManageSharedAccessKey`.
  final String? defaultPrimaryKey,

  /// The secondary connection string for the
  /// authorization rule `RootManageSharedAccessKey`.
  final String? defaultSecondaryConnectionString,

  /// The alias of the secondary connection string for the
  /// authorization rule `RootManageSharedAccessKey`.
  final String? defaultSecondaryConnectionStringAlias,

  /// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
  final String? defaultSecondaryKey,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? kafkaEnabled,

  /// The Azure location where the EventHub Namespace exists
  final String? location,

  /// Specifies the maximum number of throughput units when Auto Inflate is Enabled.
  final int? maximumThroughputUnits,
  final String? name,
  final String? resourceGroupName,

  /// Defines which tier to use.
  final String? sku,

  /// A mapping of tags to assign to the EventHub Namespace.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoInflateEnabled': ?autoInflateEnabled,
      'capacity': ?capacity,
      'dedicatedClusterId': ?dedicatedClusterId,
      'defaultPrimaryConnectionString': ?defaultPrimaryConnectionString,
      'defaultPrimaryConnectionStringAlias':
          ?defaultPrimaryConnectionStringAlias,
      'defaultPrimaryKey': ?defaultPrimaryKey,
      'defaultSecondaryConnectionString': ?defaultSecondaryConnectionString,
      'defaultSecondaryConnectionStringAlias':
          ?defaultSecondaryConnectionStringAlias,
      'defaultSecondaryKey': ?defaultSecondaryKey,
      'id': ?id,
      'kafkaEnabled': ?kafkaEnabled,
      'location': ?location,
      'maximumThroughputUnits': ?maximumThroughputUnits,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoInflateEnabled: pulumi.decodeOptional(
        map['autoInflateEnabled'],
        pulumi.decodeBool,
      ),
      capacity: pulumi.decodeOptional(map['capacity'], pulumi.decodeInt),
      dedicatedClusterId: pulumi.decodeOptional(
        map['dedicatedClusterId'],
        pulumi.decodeString,
      ),
      defaultPrimaryConnectionString: pulumi.decodeOptional(
        map['defaultPrimaryConnectionString'],
        pulumi.decodeString,
      ),
      defaultPrimaryConnectionStringAlias: pulumi.decodeOptional(
        map['defaultPrimaryConnectionStringAlias'],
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
      defaultSecondaryConnectionStringAlias: pulumi.decodeOptional(
        map['defaultSecondaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
      defaultSecondaryKey: pulumi.decodeOptional(
        map['defaultSecondaryKey'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kafkaEnabled: pulumi.decodeOptional(
        map['kafkaEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumThroughputUnits: pulumi.decodeOptional(
        map['maximumThroughputUnits'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
