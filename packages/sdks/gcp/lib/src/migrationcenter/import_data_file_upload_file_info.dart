// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImportDataFileUploadFileInfo({
  /// (Output)
  /// The headers that were used to sign the URI.
  final pulumi.Input<Map<String, String>?>? headers,

  /// (Output)
  /// Upload URI for the file.
  final pulumi.Input<String?>? signedUri,

  /// (Output)
  /// Expiration time of the upload URI.
  final pulumi.Input<String?>? uriExpirationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers': ?headers,
      'signedUri': ?signedUri,
      'uriExpirationTime': ?uriExpirationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      signedUri: pulumi.decodeOptionalInput(
        map['signedUri'],
        pulumi.decodeString,
      ),
      uriExpirationTime: pulumi.decodeOptionalInput(
        map['uriExpirationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
