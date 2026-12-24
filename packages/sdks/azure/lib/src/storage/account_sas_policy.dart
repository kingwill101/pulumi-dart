// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountSasPolicy({
  /// The SAS expiration action. Possible values are `Log` and `Block`. Defaults to `Log`.
  final pulumi.Input<String?>? expirationAction,

  /// The SAS expiration period in format of `DD.HH:MM:SS`.
  required final pulumi.Input<String> expirationPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationAction': ?expirationAction,
      'expirationPeriod': expirationPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationAction: pulumi.decodeOptionalInput(
        map['expirationAction'],
        pulumi.decodeString,
      ),
      expirationPeriod: pulumi.decodeInput(
        map['expirationPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
