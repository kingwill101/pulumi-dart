// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Namespace resources.
class const NamespaceState({
  /// Specifies the supported Azure location where the Azure Relay Namespace exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The Identifier for Azure Insights metrics.
  final pulumi.Input<String?>? metricId,

  /// Specifies the name of the Azure Relay Namespace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The primary connection string for the authorization rule `RootManageSharedAccessKey`.
  final pulumi.Input<String?>? primaryConnectionString,

  /// The primary access key for the authorization rule `RootManageSharedAccessKey`.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group in which to create the Azure Relay Namespace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The secondary connection string for the authorization rule `RootManageSharedAccessKey`.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
  final pulumi.Input<String?>? secondaryKey,

  /// The name of the SKU to use. At this time the only supported value is `Standard`.
  final pulumi.Input<String?>? skuName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'metricId': ?metricId,
      'name': ?name,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryKey': ?primaryKey,
      'resourceGroupName': ?resourceGroupName,
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryKey': ?secondaryKey,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metricId: pulumi.decodeOptionalInput(
        map['metricId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryConnectionString: pulumi.decodeOptionalInput(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptionalInput(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
