// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sas_datastore_secrets.dart';

/// SAS datastore credentials configuration.
class const SasDatastoreCredentials({
  /// Enum to determine the datastore credentials type.
  /// Expected value is 'Sas'.
  required final pulumi.Input<String> credentialsType,

  /// [Required] Storage container secrets.
  required final pulumi.Input<SasDatastoreSecrets> secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsType': credentialsType,
      'secrets':
          pulumi.Input.mapInputValue<SasDatastoreSecrets, Map<String, dynamic>>(
            secrets,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsType: pulumi.decodeInput(
        map['credentialsType'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeObjectInput(
        map['secrets'],
        SasDatastoreSecrets.fromMap,
      ),
    );
  }
}
