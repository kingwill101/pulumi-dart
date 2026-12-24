// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_eventhub_namespace_disaster_recovery_config_eventhub_namespace_disaster_recovery_config_args_doc}
/// The set of arguments for EventhubNamespaceDisasterRecoveryConfig.
/// {@endtemplate}
/// {@macro pulumi_eventhub_eventhub_namespace_disaster_recovery_config_eventhub_namespace_disaster_recovery_config_args_doc}
class const EventhubNamespaceDisasterRecoveryConfigArgs({
  /// Specifies the name of the Disaster Recovery Config. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the primary EventHub Namespace to replicate. Changing this forces a new resource to be created.
  required final pulumi.Input<String> namespaceName,

  /// The ID of the EventHub Namespace to replicate to.
  required final pulumi.Input<String> partnerNamespaceId,

  /// The name of the resource group in which the Disaster Recovery Config exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'namespaceName': namespaceName,
      'partnerNamespaceId': partnerNamespaceId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      partnerNamespaceId: pulumi.decodeInput(
        map['partnerNamespaceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
