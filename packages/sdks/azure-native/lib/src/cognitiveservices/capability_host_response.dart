// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapabilityHostResponse({
  /// List of AI services connections.
  final pulumi.Input<List<String>?>? aiServicesConnections,

  /// Kind of this capability host.
  final pulumi.Input<String?>? capabilityHostKind,

  /// Customer subnet info to help set up this capability host.
  final pulumi.Input<String?>? customerSubnet,

  /// The asset description text.
  final pulumi.Input<String?>? description,

  /// Provisioning state for the CapabilityHost.
  required final pulumi.Input<String> provisioningState,

  /// List of connection names from those available in the account or project to be used as a storage resource.
  final pulumi.Input<List<String>?>? storageConnections,

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags,

  /// List of connection names from those available in the account or project to be used for Thread storage.
  final pulumi.Input<List<String>?>? threadStorageConnections,

  /// List of connection names from those available in the account or project to be used for vector database (e.g. CosmosDB).
  final pulumi.Input<List<String>?>? vectorStoreConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiServicesConnections': ?aiServicesConnections,
      'capabilityHostKind': ?capabilityHostKind,
      'customerSubnet': ?customerSubnet,
      'description': ?description,
      'provisioningState': provisioningState,
      'storageConnections': ?storageConnections,
      'tags': ?tags,
      'threadStorageConnections': ?threadStorageConnections,
      'vectorStoreConnections': ?vectorStoreConnections,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiServicesConnections: pulumi.decodeOptionalInput(
        map['aiServicesConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capabilityHostKind: pulumi.decodeOptionalInput(
        map['capabilityHostKind'],
        pulumi.decodeString,
      ),
      customerSubnet: pulumi.decodeOptionalInput(
        map['customerSubnet'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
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
