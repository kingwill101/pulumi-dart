// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes fields that are relavent to the revocation of a Certificate.
class const RevocationDetailsResponse({
  /// Indicates why a Certificate was revoked.
  required final pulumi.Input<String> revocationState,

  /// The time at which this Certificate was revoked.
  required final pulumi.Input<String> revocationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revocationState': revocationState,
      'revocationTime': revocationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revocationState: pulumi.decodeInput(
        map['revocationState'],
        pulumi.decodeString,
      ),
      revocationTime: pulumi.decodeInput(
        map['revocationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
