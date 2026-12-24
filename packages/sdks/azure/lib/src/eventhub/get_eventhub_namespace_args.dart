// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_get_eventhub_namespace_get_eventhub_namespace_args_doc}
/// Arguments for getEventhubNamespace.
/// {@endtemplate}
/// {@macro pulumi_eventhub_get_eventhub_namespace_get_eventhub_namespace_args_doc}
class const GetEventhubNamespaceArgs({
  /// The name of the EventHub Namespace.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where the EventHub Namespace exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
