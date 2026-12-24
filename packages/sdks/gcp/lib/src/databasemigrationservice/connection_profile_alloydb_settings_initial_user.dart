// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileAlloydbSettingsInitialUser({
  /// The initial password for the user.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> password,

  /// (Output)
  /// Output only. Indicates if the initialUser.password field has been set.
  final pulumi.Input<bool?>? passwordSet,

  /// The database username.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'passwordSet': ?passwordSet,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      passwordSet: pulumi.decodeOptionalInput(
        map['passwordSet'],
        pulumi.decodeBool,
      ),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
