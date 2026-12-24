// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Data Lake Gen1 datastore configuration.
class AzureDataLakeGen1DatastoreResponse {
  /// [Required] Account credentials.
  final pulumi.Input<dynamic> credentials;

  /// Enum to determine the datastore contents type.
  /// Expected value is 'AzureDataLakeGen1'.
  final pulumi.Input<String> datastoreType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Readonly property to indicate if datastore is the workspace default datastore
  final pulumi.Input<bool> isDefault;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Azure Resource Group name
  final pulumi.Input<String?>? resourceGroup;

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<String?>? serviceDataAccessAuthIdentity;

  /// [Required] Azure Data Lake store name.
  final pulumi.Input<String> storeName;

  /// Azure Subscription Id
  final pulumi.Input<String?>? subscriptionId;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [AzureDataLakeGen1DatastoreResponse].
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
  /// [isDefault] Readonly property to indicate if datastore is the workspace default datastore
  /// [properties] The asset property dictionary.
  /// [resourceGroup] Azure Resource Group name
  /// [serviceDataAccessAuthIdentity] Indicates which identity to use to authenticate service data access to customer's storage.
  /// [storeName] [Required] Azure Data Lake store name.
  /// [subscriptionId] Azure Subscription Id
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    required this.credentials,
    required this.datastoreType,
    this.description,
    required this.isDefault,
    this.properties,
    this.resourceGroup,
    pulumi.Input<String?>? serviceDataAccessAuthIdentity,
    required this.storeName,
    this.subscriptionId,
    this.tags,
  }) : serviceDataAccessAuthIdentity =
           serviceDataAccessAuthIdentity ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
      'isDefault': isDefault,
      'properties': ?properties,
      'resourceGroup': ?resourceGroup,
      'serviceDataAccessAuthIdentity': ?serviceDataAccessAuthIdentity,
      'storeName': storeName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeInput(map['credentials'], (value) => value),
      datastoreType: pulumi.decodeInput(
        map['datastoreType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      serviceDataAccessAuthIdentity: pulumi.decodeOptionalInput(
        map['serviceDataAccessAuthIdentity'],
        pulumi.decodeString,
      ),
      storeName: pulumi.decodeInput(map['storeName'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
