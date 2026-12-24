// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolSignInPolicy({
  /// The sign in methods your user pool supports as the first factor. This is a list of strings, allowed values are `PASSWORD`, `EMAIL_OTP`, `SMS_OTP`, and `WEB_AUTHN`.
  final pulumi.Input<List<String>?>? allowedFirstAuthFactors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFirstAuthFactors': ?allowedFirstAuthFactors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFirstAuthFactors: pulumi.decodeOptionalInput(
        map['allowedFirstAuthFactors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
