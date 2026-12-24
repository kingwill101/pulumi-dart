// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserName({
  /// The family name of the user.
  required final pulumi.Input<String> familyName,

  /// The name that is typically displayed when the name is shown for display.
  final pulumi.Input<String?>? formatted,

  /// The given name of the user.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> givenName,

  /// The honorific prefix of the user.
  final pulumi.Input<String?>? honorificPrefix,

  /// The honorific suffix of the user.
  final pulumi.Input<String?>? honorificSuffix,

  /// The middle name of the user.
  final pulumi.Input<String?>? middleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'familyName': familyName,
      'formatted': ?formatted,
      'givenName': givenName,
      'honorificPrefix': ?honorificPrefix,
      'honorificSuffix': ?honorificSuffix,
      'middleName': ?middleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      familyName: pulumi.decodeInput(map['familyName'], pulumi.decodeString),
      formatted: pulumi.decodeOptionalInput(
        map['formatted'],
        pulumi.decodeString,
      ),
      givenName: pulumi.decodeInput(map['givenName'], pulumi.decodeString),
      honorificPrefix: pulumi.decodeOptionalInput(
        map['honorificPrefix'],
        pulumi.decodeString,
      ),
      honorificSuffix: pulumi.decodeOptionalInput(
        map['honorificSuffix'],
        pulumi.decodeString,
      ),
      middleName: pulumi.decodeOptionalInput(
        map['middleName'],
        pulumi.decodeString,
      ),
    );
  }
}
