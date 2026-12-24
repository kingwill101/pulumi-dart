// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_selector.dart';

class const SecretArchiveSettings({
  /// The selection of the managed identity to use with this vault URI. The identity type must be either system assigned or user assigned.
  final pulumi.Input<IdentitySelector?>? associatedIdentity,

  /// The URI for the key vault used as the secret archive.
  final pulumi.Input<String?>? vaultUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySelector,
            Map<String, dynamic>
          >(associatedIdentity, (value) => value.toMap()),
      'vaultUri': ?vaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedIdentity: pulumi.decodeOptionalObjectInput(
        map['associatedIdentity'],
        IdentitySelector.fromMap,
      ),
      vaultUri: pulumi.decodeOptionalInput(
        map['vaultUri'],
        pulumi.decodeString,
      ),
    );
  }
}
