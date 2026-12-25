import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectAuthPoliciesMfaFactors({
  /// Whether a code delivered through your own channel can be used. Defaults to `false`.
  final pulumi.Input<bool?>? custom,

  /// Whether a code sent by email can be used. Defaults to `true`.
  final pulumi.Input<bool?>? email,

  /// Whether a code sent by SMS can be used. Defaults to `true`.
  final pulumi.Input<bool?>? phone,

  /// Whether an authenticator app (TOTP) can be used. Defaults to `true`.
  final pulumi.Input<bool?>? totp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'custom': ?custom,
      'email': ?email,
      'phone': ?phone,
      'totp': ?totp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      custom: pulumi.decodeOptionalInput(map['custom'], pulumi.decodeBool),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeBool),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeBool),
      totp: pulumi.decodeOptionalInput(map['totp'], pulumi.decodeBool),
    );
  }
}
