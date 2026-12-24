// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The certificate authentication properties for the client.
class const ClientCertificateAuthenticationResponse({
  /// The list of thumbprints that are allowed during client authentication. This property is required only if the validationScheme is 'ThumbprintMatch'.
  final pulumi.Input<List<String>?>? allowedThumbprints,

  /// The validation scheme used to authenticate the client. Default value is SubjectMatchesAuthenticationName.
  final pulumi.Input<String?>? validationScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedThumbprints': ?allowedThumbprints,
      'validationScheme': ?validationScheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedThumbprints: pulumi.decodeOptionalInput(
        map['allowedThumbprints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validationScheme: pulumi.decodeOptionalInput(
        map['validationScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
