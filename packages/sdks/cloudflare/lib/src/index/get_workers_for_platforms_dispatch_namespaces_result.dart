// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersForPlatformsDispatchNamespacesResult({
  /// Identifier.
  required final pulumi.Input<String> createdBy,

  /// When the script was created.
  required final pulumi.Input<String> createdOn,

  /// Name of the Workers for Platforms dispatch namespace.
  required final pulumi.Input<String> id,

  /// Identifier.
  required final pulumi.Input<String> modifiedBy,

  /// When the script was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// API Resource UUID tag.
  required final pulumi.Input<String> namespaceId,

  /// The current number of scripts in this Dispatch Namespace.
  required final pulumi.Input<int> scriptCount,

  /// Whether the Workers in the namespace are executed in a "trusted" manner. When a Worker is trusted, it has access to the shared caches for the zone in the Cache API, and has access to the `request.cf` object on incoming Requests. When a Worker is untrusted, caches are not shared across the zone, and `request.cf` is undefined. By default, Workers in a namespace are "untrusted".
  required final pulumi.Input<bool> trustedWorkers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdBy': createdBy,
      'createdOn': createdOn,
      'id': id,
      'modifiedBy': modifiedBy,
      'modifiedOn': modifiedOn,
      'namespaceId': namespaceId,
      'scriptCount': scriptCount,
      'trustedWorkers': trustedWorkers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedBy: pulumi.decodeInput(map['modifiedBy'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      scriptCount: pulumi.decodeInput(map['scriptCount'], pulumi.decodeInt),
      trustedWorkers: pulumi.decodeInput(
        map['trustedWorkers'],
        pulumi.decodeBool,
      ),
    );
  }
}
