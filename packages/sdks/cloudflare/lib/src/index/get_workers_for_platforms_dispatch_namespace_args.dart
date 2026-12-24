// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_workers_for_platforms_dispatch_namespace_get_workers_for_platforms_dispatch_namespace_args_doc}
/// Arguments for getWorkersForPlatformsDispatchNamespace.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_for_platforms_dispatch_namespace_get_workers_for_platforms_dispatch_namespace_args_doc}
class const GetWorkersForPlatformsDispatchNamespaceArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Name of the Workers for Platforms dispatch namespace.
  required final pulumi.Input<String> dispatchNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'dispatchNamespace': dispatchNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      dispatchNamespace: pulumi.decodeInput(
        map['dispatchNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
