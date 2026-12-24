// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_service_environmen_encryption_key_reference.dart';

/// The encryption configuration for the integration service environment.
class const IntegrationServiceEnvironmenEncryptionConfiguration({
  /// The encryption key reference.
  final pulumi.Input<IntegrationServiceEnvironmenEncryptionKeyReference?>?
  encryptionKeyReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionKeyReference':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationServiceEnvironmenEncryptionKeyReference,
            Map<String, dynamic>
          >(encryptionKeyReference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionKeyReference: pulumi.decodeOptionalObjectInput(
        map['encryptionKeyReference'],
        IntegrationServiceEnvironmenEncryptionKeyReference.fromMap,
      ),
    );
  }
}
