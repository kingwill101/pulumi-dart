// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_protection_intent_args_doc}
/// The set of arguments for ProtectionIntent.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_protection_intent_args_doc}
class const ProtectionIntentArgs({
  /// Optional ETag.
  final pulumi.Input<String?>? eTag,

  /// Fabric name associated with the backup item.
  required final pulumi.Input<String> fabricName,

  /// Intent object name.
  final pulumi.Input<String?>? intentObjectName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// ProtectionIntentResource properties
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'fabricName': fabricName,
      'intentObjectName': ?intentObjectName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      intentObjectName: pulumi.decodeOptionalInput(
        map['intentObjectName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
