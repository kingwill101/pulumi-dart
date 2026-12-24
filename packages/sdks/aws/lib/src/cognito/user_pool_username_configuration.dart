// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolUsernameConfiguration({
  /// Whether username case sensitivity will be applied for all users in the user pool through Cognito APIs.
  final pulumi.Input<bool?>? caseSensitive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caseSensitive': ?caseSensitive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
    );
  }
}
