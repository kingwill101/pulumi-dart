// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_list_app_service_plan_hybrid_connection_keys_args_doc}
/// Arguments for listAppServicePlanHybridConnectionKeys.
/// {@endtemplate}
/// {@macro pulumi_web_list_app_service_plan_hybrid_connection_keys_args_doc}
class const ListAppServicePlanHybridConnectionKeysArgs({
  /// Name of the App Service plan.
  required final pulumi.Input<String> name,

  /// Name of the Service Bus namespace.
  required final pulumi.Input<String> namespaceName,

  /// Name of the Service Bus relay.
  required final pulumi.Input<String> relayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'namespaceName': namespaceName,
      'relayName': relayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      relayName: pulumi.decodeInput(map['relayName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
