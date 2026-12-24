// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class CapabilityHostProperties {
  /// List of Aca Environment connections.
  final pulumi.Input<List<String>?>? acaEnvironmentConnections;

  /// List of AI services connections.
  final pulumi.Input<List<String>?>? aiServicesConnections;

  /// Kind of this capability host.
  final pulumi.Input<dynamic>? capabilityHostKind;

  /// Customer subnet info to help set up this capability host.
  final pulumi.Input<String?>? customerSubnet;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// List of Storage connections.
  final pulumi.Input<List<String>?>? storageConnections;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// List of Thread storage connections.
  final pulumi.Input<List<String>?>? threadStorageConnections;

  /// List of VectorStore connections.
  final pulumi.Input<List<String>?>? vectorStoreConnections;

  /// Creates a new [CapabilityHostProperties].
  /// [acaEnvironmentConnections] List of Aca Environment connections.
  /// [aiServicesConnections] List of AI services connections.
  /// [capabilityHostKind] Kind of this capability host.
  /// [customerSubnet] Customer subnet info to help set up this capability host.
  /// [description] The asset description text.
  /// [properties] The asset property dictionary.
  /// [storageConnections] List of Storage connections.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  /// [threadStorageConnections] List of Thread storage connections.
  /// [vectorStoreConnections] List of VectorStore connections.
  new({
    this.acaEnvironmentConnections,
    this.aiServicesConnections,
    pulumi.Input<dynamic>? capabilityHostKind,
    this.customerSubnet,
    this.description,
    this.properties,
    this.storageConnections,
    this.tags,
    this.threadStorageConnections,
    this.vectorStoreConnections,
  }) : capabilityHostKind =
           capabilityHostKind ?? pulumi.Input.fromValue('Agents');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acaEnvironmentConnections': ?acaEnvironmentConnections,
      'aiServicesConnections': ?aiServicesConnections,
      'capabilityHostKind': ?capabilityHostKind,
      'customerSubnet': ?customerSubnet,
      'description': ?description,
      'properties': ?properties,
      'storageConnections': ?storageConnections,
      'tags': ?tags,
      'threadStorageConnections': ?threadStorageConnections,
      'vectorStoreConnections': ?vectorStoreConnections,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acaEnvironmentConnections: pulumi.decodeOptionalInput(
        map['acaEnvironmentConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      aiServicesConnections: pulumi.decodeOptionalInput(
        map['aiServicesConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capabilityHostKind: pulumi.decodeOptionalInput(
        map['capabilityHostKind'],
        (value) => value,
      ),
      customerSubnet: pulumi.decodeOptionalInput(
        map['customerSubnet'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storageConnections: pulumi.decodeOptionalInput(
        map['storageConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threadStorageConnections: pulumi.decodeOptionalInput(
        map['threadStorageConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vectorStoreConnections: pulumi.decodeOptionalInput(
        map['vectorStoreConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
