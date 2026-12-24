// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The username/password for a database user. Used for specifying initial users at cluster creation time.
class const UserPasswordResponse({
  /// The initial password for the user.
  required final pulumi.Input<String> password,

  /// Indicates if the initial_user.password field has been set.
  required final pulumi.Input<bool> passwordSet,

  /// The database username.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'passwordSet': passwordSet,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      passwordSet: pulumi.decodeInput(map['passwordSet'], pulumi.decodeBool),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
