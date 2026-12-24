// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A resource that contains a URI to which a data file can be uploaded.
class const UploadFileInfoResponseMigrationcenterV1alpha1({
  /// The headers that were used to sign the URL.
  required final pulumi.Input<Map<String, String>> headers,

  /// Upload URI for the file.
  required final pulumi.Input<String> signedUri,

  /// Expiration time of the upload URI.
  required final pulumi.Input<String> uriExpirationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers': headers,
      'signedUri': signedUri,
      'uriExpirationTime': uriExpirationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      signedUri: pulumi.decodeInput(map['signedUri'], pulumi.decodeString),
      uriExpirationTime: pulumi.decodeInput(
        map['uriExpirationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
