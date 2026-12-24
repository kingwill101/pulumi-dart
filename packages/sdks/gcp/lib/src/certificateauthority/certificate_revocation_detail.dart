// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateRevocationDetail({
  /// (Output)
  /// Indicates why a Certificate was revoked.
  final pulumi.Input<String?>? revocationState,

  /// (Output)
  /// The time at which this Certificate was revoked.
  final pulumi.Input<String?>? revocationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revocationState': ?revocationState,
      'revocationTime': ?revocationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revocationState: pulumi.decodeOptionalInput(
        map['revocationState'],
        pulumi.decodeString,
      ),
      revocationTime: pulumi.decodeOptionalInput(
        map['revocationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
