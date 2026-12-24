// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SourceCodeToken resources.
class const SourceCodeTokenState({
  /// The OAuth access token.
  final pulumi.Input<String?>? token,

  /// The OAuth access token secret.
  final pulumi.Input<String?>? tokenSecret,

  /// The source control type. Possible values are `BitBucket`, `Dropbox`, `GitHub` and `OneDrive`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': ?token,
      'tokenSecret': ?tokenSecret,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
      tokenSecret: pulumi.decodeOptionalInput(
        map['tokenSecret'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
