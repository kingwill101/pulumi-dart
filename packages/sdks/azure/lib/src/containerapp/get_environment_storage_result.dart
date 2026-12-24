// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnvironmentStorage.
class const GetEnvironmentStorageResult({
  /// The access mode to connect this storage to the Container App.
  final String? accessMode,

  /// The Azure Storage Account in which the Share is located.
  final String? accountName,
  final String? containerAppEnvironmentId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The NFS server URL for the Azure File Share.
  final String? nfsServerUrl,

  /// The name of the Azure Storage Share.
  final String? shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'accountName': ?accountName,
      'containerAppEnvironmentId': ?containerAppEnvironmentId,
      'id': ?id,
      'name': ?name,
      'nfsServerUrl': ?nfsServerUrl,
      'shareName': ?shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptional(map['accessMode'], pulumi.decodeString),
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      containerAppEnvironmentId: pulumi.decodeOptional(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nfsServerUrl: pulumi.decodeOptional(
        map['nfsServerUrl'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeOptional(map['shareName'], pulumi.decodeString),
    );
  }
}
