// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkersForPlatformsDispatchNamespace resources.
class const WorkersForPlatformsDispatchNamespaceState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Identifier.
  final pulumi.Input<String?>? createdBy,

  /// When the script was created.
  final pulumi.Input<String?>? createdOn,

  /// Identifier.
  final pulumi.Input<String?>? modifiedBy,

  /// When the script was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The name of the dispatch namespace.
  final pulumi.Input<String?>? name,

  /// API Resource UUID tag.
  final pulumi.Input<String?>? namespaceId,

  /// Name of the Workers for Platforms dispatch namespace.
  final pulumi.Input<String?>? namespaceName,

  /// The current number of scripts in this Dispatch Namespace.
  final pulumi.Input<int?>? scriptCount,

  /// Whether the Workers in the namespace are executed in a "trusted" manner. When a Worker is trusted, it has access to the shared caches for the zone in the Cache API, and has access to the `request.cf` object on incoming Requests. When a Worker is untrusted, caches are not shared across the zone, and `request.cf` is undefined. By default, Workers in a namespace are "untrusted".
  final pulumi.Input<bool?>? trustedWorkers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdBy': ?createdBy,
      'createdOn': ?createdOn,
      'modifiedBy': ?modifiedBy,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'scriptCount': ?scriptCount,
      'trustedWorkers': ?trustedWorkers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      modifiedBy: pulumi.decodeOptionalInput(
        map['modifiedBy'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      scriptCount: pulumi.decodeOptionalInput(
        map['scriptCount'],
        pulumi.decodeInt,
      ),
      trustedWorkers: pulumi.decodeOptionalInput(
        map['trustedWorkers'],
        pulumi.decodeBool,
      ),
    );
  }
}
