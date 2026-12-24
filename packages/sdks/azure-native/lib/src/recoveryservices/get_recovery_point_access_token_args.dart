// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadproperties.dart';

/// {@template pulumi_recoveryservices_get_recovery_point_access_token_args_doc}
/// Arguments for getRecoveryPointAccessToken.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_recovery_point_access_token_args_doc}
class const GetRecoveryPointAccessTokenArgs({
  /// Name of the container.
  required final pulumi.Input<String> containerName,

  /// Optional ETag.
  final pulumi.Input<String?>? eTag,

  /// Fabric name associated with the container.
  required final pulumi.Input<String> fabricName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// AADPropertiesResource properties
  final pulumi.Input<AADProperties?>? properties,

  /// Name of the Protected Item.
  required final pulumi.Input<String> protectedItemName,

  /// Recovery Point Id
  required final pulumi.Input<String> recoveryPointId,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'eTag': ?eTag,
      'fabricName': fabricName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AADProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'protectedItemName': protectedItemName,
      'recoveryPointId': recoveryPointId,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AADProperties.fromMap,
      ),
      protectedItemName: pulumi.decodeInput(
        map['protectedItemName'],
        pulumi.decodeString,
      ),
      recoveryPointId: pulumi.decodeInput(
        map['recoveryPointId'],
        pulumi.decodeString,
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
