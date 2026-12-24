// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authorized groundstation.
class const AuthorizedGroundstationResponse({
  /// Date of authorization expiration.
  required final pulumi.Input<String> expirationDate,

  /// Groundstation name.
  required final pulumi.Input<String> groundStation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationDate': expirationDate,
      'groundStation': groundStation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      groundStation: pulumi.decodeInput(
        map['groundStation'],
        pulumi.decodeString,
      ),
    );
  }
}
