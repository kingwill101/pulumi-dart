import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectAuthPoliciesPasswordPwned({
  /// Whether passwords are checked when a user signs up, signs in or sets a password. On its own this only records the result on the user. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Whether signing in with a breached password is refused until the password is reset. Defaults to `false`.
  final pulumi.Input<bool?>? sessions,

  /// Whether a breached password is rejected when a user signs up or sets a new password. Defaults to `false`.
  final pulumi.Input<bool?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'sessions': ?sessions,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      sessions: pulumi.decodeOptionalInput(map['sessions'], pulumi.decodeBool),
      users: pulumi.decodeOptionalInput(map['users'], pulumi.decodeBool),
    );
  }
}
