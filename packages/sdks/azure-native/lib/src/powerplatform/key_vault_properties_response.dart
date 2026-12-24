// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_properties_response.dart';

/// Settings concerning key vault encryption for a configuration store.
class const KeyVaultPropertiesResponse({
  /// Uri of KeyVault
  final pulumi.Input<String?>? id,

  /// Identity of the secret that includes name and version.
  final pulumi.Input<KeyPropertiesResponse?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            KeyPropertiesResponse,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        KeyPropertiesResponse.fromMap,
      ),
    );
  }
}
