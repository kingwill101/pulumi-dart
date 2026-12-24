// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WebApplication certificate.
class const CertResponse({
  /// Gets or sets the Certificate data.
  final pulumi.Input<String?>? certData,

  /// Gets or sets a value indicating whether certificate is needed or not.
  final pulumi.Input<bool?>? certNeeded,

  /// Gets or sets a value indicating whether certificate is provided or not.
  final pulumi.Input<bool?>? certProvided,

  /// Gets or sets the type of secret store for the certificate.
  final pulumi.Input<String?>? secretStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certData': ?certData,
      'certNeeded': ?certNeeded,
      'certProvided': ?certProvided,
      'secretStore': ?secretStore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certData: pulumi.decodeOptionalInput(
        map['certData'],
        pulumi.decodeString,
      ),
      certNeeded: pulumi.decodeOptionalInput(
        map['certNeeded'],
        pulumi.decodeBool,
      ),
      certProvided: pulumi.decodeOptionalInput(
        map['certProvided'],
        pulumi.decodeBool,
      ),
      secretStore: pulumi.decodeOptionalInput(
        map['secretStore'],
        pulumi.decodeString,
      ),
    );
  }
}
