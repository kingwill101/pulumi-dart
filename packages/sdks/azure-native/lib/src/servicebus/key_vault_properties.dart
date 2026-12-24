// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_identity_properties.dart';

/// Properties to configure keyVault Properties
class const KeyVaultProperties({
  final pulumi.Input<UserAssignedIdentityProperties?>? identity,

  /// Name of the Key from KeyVault
  final pulumi.Input<String?>? keyName,

  /// Uri of KeyVault
  final pulumi.Input<String?>? keyVaultUri,

  /// Version of KeyVault
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            UserAssignedIdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyName': ?keyName,
      'keyVaultUri': ?keyVaultUri,
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        UserAssignedIdentityProperties.fromMap,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
