// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFunctionAppHostKeys.
class const GetFunctionAppHostKeysResult({
  /// Function App resource's Blobs Extension system key.
  final String? blobsExtensionKey,

  /// Function App resource's default function key.
  final String? defaultFunctionKey,

  /// Function App resource's Durable Task Extension system key.
  final String? durabletaskExtensionKey,

  /// Function App resource's Event Grid Extension Config system key.
  final String? eventGridExtensionConfigKey,
  final String? eventGridExtensionKey,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Function App resource's secret key
  final String? primaryKey,
  final String? resourceGroupName,

  /// Function App resource's SignalR Extension system key.
  final String? signalrExtensionKey,

  /// Function App resource's Web PubSub Extension system key.
  final String? webpubsubExtensionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobsExtensionKey': ?blobsExtensionKey,
      'defaultFunctionKey': ?defaultFunctionKey,
      'durabletaskExtensionKey': ?durabletaskExtensionKey,
      'eventGridExtensionConfigKey': ?eventGridExtensionConfigKey,
      'eventGridExtensionKey': ?eventGridExtensionKey,
      'id': ?id,
      'name': ?name,
      'primaryKey': ?primaryKey,
      'resourceGroupName': ?resourceGroupName,
      'signalrExtensionKey': ?signalrExtensionKey,
      'webpubsubExtensionKey': ?webpubsubExtensionKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobsExtensionKey: pulumi.decodeOptional(
        map['blobsExtensionKey'],
        pulumi.decodeString,
      ),
      defaultFunctionKey: pulumi.decodeOptional(
        map['defaultFunctionKey'],
        pulumi.decodeString,
      ),
      durabletaskExtensionKey: pulumi.decodeOptional(
        map['durabletaskExtensionKey'],
        pulumi.decodeString,
      ),
      eventGridExtensionConfigKey: pulumi.decodeOptional(
        map['eventGridExtensionConfigKey'],
        pulumi.decodeString,
      ),
      eventGridExtensionKey: pulumi.decodeOptional(
        map['eventGridExtensionKey'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      signalrExtensionKey: pulumi.decodeOptional(
        map['signalrExtensionKey'],
        pulumi.decodeString,
      ),
      webpubsubExtensionKey: pulumi.decodeOptional(
        map['webpubsubExtensionKey'],
        pulumi.decodeString,
      ),
    );
  }
}
