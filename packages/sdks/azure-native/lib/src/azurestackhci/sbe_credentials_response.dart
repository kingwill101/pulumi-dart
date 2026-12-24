// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// secrets used for solution builder extension (SBE) partner extensibility.
class const SbeCredentialsResponse({
  /// secret name expected for Enterprise Cloud Engine (ECE).
  final pulumi.Input<String?>? eceSecretName,

  /// secret URI stored in keyvault.
  final pulumi.Input<String?>? secretLocation,

  /// secret name stored in keyvault.
  final pulumi.Input<String?>? secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eceSecretName': ?eceSecretName,
      'secretLocation': ?secretLocation,
      'secretName': ?secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eceSecretName: pulumi.decodeOptionalInput(
        map['eceSecretName'],
        pulumi.decodeString,
      ),
      secretLocation: pulumi.decodeOptionalInput(
        map['secretLocation'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
    );
  }
}
