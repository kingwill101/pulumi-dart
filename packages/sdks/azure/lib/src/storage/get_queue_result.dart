// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getQueue.
class const GetQueueResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A mapping of MetaData for this Queue.
  final Map<String, String>? metadata,
  final String? name,

  /// The Resource Manager ID of this Storage Queue.
  final String? resourceManagerId,
  final String? storageAccountId,
  final String? storageAccountName,

  /// The data plane URL of the Storage Queue in the format of `&lt;storage queue endpoint&gt;/&lt;queue name&gt;`. E.g. `https://example.queue.core.windows.net/queue1`.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'resourceManagerId': ?resourceManagerId,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceManagerId: pulumi.decodeOptional(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptional(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
