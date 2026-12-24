// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_get_service_bus_namespace_get_service_bus_namespace_args_doc}
/// Arguments for getServiceBusNamespace.
/// {@endtemplate}
/// {@macro pulumi_eventhub_get_service_bus_namespace_get_service_bus_namespace_args_doc}
class const GetServiceBusNamespaceArgs({
  /// Specifies the name of the ServiceBus Namespace.
  required final pulumi.Input<String> name,

  /// Specifies the name of the Resource Group where the ServiceBus Namespace exists.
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
