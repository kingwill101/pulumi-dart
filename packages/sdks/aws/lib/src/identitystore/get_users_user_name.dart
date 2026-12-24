// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUsersUserName({
  /// Family name of the user.
  required final pulumi.Input<String> familyName,

  /// Name that is typically displayed when the name is shown for display.
  required final pulumi.Input<String> formatted,

  /// Given name of the user.
  required final pulumi.Input<String> givenName,

  /// Honorific prefix of the user.
  required final pulumi.Input<String> honorificPrefix,

  /// Honorific suffix of the user.
  required final pulumi.Input<String> honorificSuffix,

  /// Middle name of the user.
  required final pulumi.Input<String> middleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'familyName': familyName,
      'formatted': formatted,
      'givenName': givenName,
      'honorificPrefix': honorificPrefix,
      'honorificSuffix': honorificSuffix,
      'middleName': middleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      familyName: pulumi.decodeInput(map['familyName'], pulumi.decodeString),
      formatted: pulumi.decodeInput(map['formatted'], pulumi.decodeString),
      givenName: pulumi.decodeInput(map['givenName'], pulumi.decodeString),
      honorificPrefix: pulumi.decodeInput(
        map['honorificPrefix'],
        pulumi.decodeString,
      ),
      honorificSuffix: pulumi.decodeInput(
        map['honorificSuffix'],
        pulumi.decodeString,
      ),
      middleName: pulumi.decodeInput(map['middleName'], pulumi.decodeString),
    );
  }
}
