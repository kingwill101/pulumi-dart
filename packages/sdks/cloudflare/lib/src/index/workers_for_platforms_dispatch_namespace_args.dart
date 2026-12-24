// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_workers_for_platforms_dispatch_namespace_workers_for_platforms_dispatch_namespace_args_doc}
/// The set of arguments for WorkersForPlatformsDispatchNamespace.
/// {@endtemplate}
/// {@macro pulumi_index_workers_for_platforms_dispatch_namespace_workers_for_platforms_dispatch_namespace_args_doc}
class const WorkersForPlatformsDispatchNamespaceArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// The name of the dispatch namespace.
  final pulumi.Input<String?>? name,

  /// Whether the Workers in the namespace are executed in a "trusted" manner. When a Worker is trusted, it has access to the shared caches for the zone in the Cache API, and has access to the `request.cf` object on incoming Requests. When a Worker is untrusted, caches are not shared across the zone, and `request.cf` is undefined. By default, Workers in a namespace are "untrusted".
  final pulumi.Input<bool?>? trustedWorkers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'name': ?name,
      'trustedWorkers': ?trustedWorkers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      trustedWorkers: pulumi.decodeOptionalInput(
        map['trustedWorkers'],
        pulumi.decodeBool,
      ),
    );
  }
}
