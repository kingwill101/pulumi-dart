// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_list_web_app_hybrid_connection_keys_slot_args_doc}
/// Arguments for listWebAppHybridConnectionKeysSlot.
/// {@endtemplate}
/// {@macro pulumi_web_list_web_app_hybrid_connection_keys_slot_args_doc}
class const ListWebAppHybridConnectionKeysSlotArgs({
  /// The name of the web app.
  required final pulumi.Input<String> name,

  /// The namespace for this hybrid connection.
  required final pulumi.Input<String> namespaceName,

  /// The relay name for this hybrid connection.
  required final pulumi.Input<String> relayName,

  /// Name of the resource group to which the resource belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the slot for the web app.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'namespaceName': namespaceName,
      'relayName': relayName,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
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
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
