// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EventhubNamespaceDisasterRecoveryConfig resources.
class const EventhubNamespaceDisasterRecoveryConfigState({
  /// Specifies the name of the Disaster Recovery Config. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the primary EventHub Namespace to replicate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? namespaceName,

  /// The ID of the EventHub Namespace to replicate to.
  final pulumi.Input<String?>? partnerNamespaceId,

  /// The name of the resource group in which the Disaster Recovery Config exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'namespaceName': ?namespaceName,
      'partnerNamespaceId': ?partnerNamespaceId,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      partnerNamespaceId: pulumi.decodeOptionalInput(
        map['partnerNamespaceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
