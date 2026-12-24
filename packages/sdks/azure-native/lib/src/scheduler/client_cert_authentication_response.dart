// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClientCertAuthenticationResponse({
  /// Gets or sets the certificate expiration date.
  final pulumi.Input<String?>? certificateExpirationDate,

  /// Gets or sets the certificate subject name.
  final pulumi.Input<String?>? certificateSubjectName,

  /// Gets or sets the certificate thumbprint.
  final pulumi.Input<String?>? certificateThumbprint,

  /// Gets or sets the certificate password, return value will always be empty.
  final pulumi.Input<String?>? password,

  /// Gets or sets the pfx certificate. Accepts certification in base64 encoding, return value will always be empty.
  final pulumi.Input<String?>? pfx,

  /// Gets or sets the HTTP authentication type.
  /// Expected value is 'ClientCertificate'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateExpirationDate': ?certificateExpirationDate,
      'certificateSubjectName': ?certificateSubjectName,
      'certificateThumbprint': ?certificateThumbprint,
      'password': ?password,
      'pfx': ?pfx,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateExpirationDate: pulumi.decodeOptionalInput(
        map['certificateExpirationDate'],
        pulumi.decodeString,
      ),
      certificateSubjectName: pulumi.decodeOptionalInput(
        map['certificateSubjectName'],
        pulumi.decodeString,
      ),
      certificateThumbprint: pulumi.decodeOptionalInput(
        map['certificateThumbprint'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      pfx: pulumi.decodeOptionalInput(map['pfx'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
