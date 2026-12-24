// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Object to hold key vault reference and the resolution status
class const KeyVaultReferenceWithStatusResponse({
  /// Reference status of the key vault secret.
  final pulumi.Input<String?>? referenceStatus,

  /// Key vault secret URI.
  final pulumi.Input<String?>? secretUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referenceStatus': ?referenceStatus,
      'secretUri': ?secretUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceStatus: pulumi.decodeOptionalInput(
        map['referenceStatus'],
        pulumi.decodeString,
      ),
      secretUri: pulumi.decodeOptionalInput(
        map['secretUri'],
        pulumi.decodeString,
      ),
    );
  }
}
