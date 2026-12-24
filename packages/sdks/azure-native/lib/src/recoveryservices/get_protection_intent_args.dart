// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_get_protection_intent_args_doc}
/// Arguments for getProtectionIntent.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_protection_intent_args_doc}
class const GetProtectionIntentArgs({
  /// Fabric name associated with the backed up item.
  required final pulumi.Input<String> fabricName,

  /// Backed up item name whose details are to be fetched.
  required final pulumi.Input<String> intentObjectName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'intentObjectName': intentObjectName,
      'resourceGroupName': resourceGroupName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      intentObjectName: pulumi.decodeInput(
        map['intentObjectName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
