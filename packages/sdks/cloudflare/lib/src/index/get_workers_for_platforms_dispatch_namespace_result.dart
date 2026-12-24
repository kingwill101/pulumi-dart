// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkersForPlatformsDispatchNamespace.
class const GetWorkersForPlatformsDispatchNamespaceResult({
  /// Identifier.
  final String? accountId,

  /// Identifier.
  final String? createdBy,

  /// When the script was created.
  final String? createdOn,

  /// Name of the Workers for Platforms dispatch namespace.
  final String? dispatchNamespace,

  /// Name of the Workers for Platforms dispatch namespace.
  final String? id,

  /// Identifier.
  final String? modifiedBy,

  /// When the script was last modified.
  final String? modifiedOn,

  /// API Resource UUID tag.
  final String? namespaceId,

  /// Name of the Workers for Platforms dispatch namespace.
  final String? namespaceName,

  /// The current number of scripts in this Dispatch Namespace.
  final int? scriptCount,

  /// Whether the Workers in the namespace are executed in a "trusted" manner. When a Worker is trusted, it has access to the shared caches for the zone in the Cache API, and has access to the `request.cf` object on incoming Requests. When a Worker is untrusted, caches are not shared across the zone, and `request.cf` is undefined. By default, Workers in a namespace are "untrusted".
  final bool? trustedWorkers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdBy': ?createdBy,
      'createdOn': ?createdOn,
      'dispatchNamespace': ?dispatchNamespace,
      'id': ?id,
      'modifiedBy': ?modifiedBy,
      'modifiedOn': ?modifiedOn,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'scriptCount': ?scriptCount,
      'trustedWorkers': ?trustedWorkers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      dispatchNamespace: pulumi.decodeOptional(
        map['dispatchNamespace'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedBy: pulumi.decodeOptional(map['modifiedBy'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptional(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      scriptCount: pulumi.decodeOptional(map['scriptCount'], pulumi.decodeInt),
      trustedWorkers: pulumi.decodeOptional(
        map['trustedWorkers'],
        pulumi.decodeBool,
      ),
    );
  }
}
