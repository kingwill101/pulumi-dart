// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secure_string.dart';

/// Custom setup script properties for a managed dedicated integration runtime.
class const IntegrationRuntimeCustomSetupScriptProperties({
  /// The URI of the Azure blob container that contains the custom setup script.
  final pulumi.Input<String?>? blobContainerUri,

  /// The SAS token of the Azure blob container.
  final pulumi.Input<SecureString?>? sasToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerUri': ?blobContainerUri,
      'sasToken':
          ?pulumi.Input.mapOptionalInputValue<
            SecureString,
            Map<String, dynamic>
          >(sasToken, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerUri: pulumi.decodeOptionalInput(
        map['blobContainerUri'],
        pulumi.decodeString,
      ),
      sasToken: pulumi.decodeOptionalObjectInput(
        map['sasToken'],
        SecureString.fromMap,
      ),
    );
  }
}
