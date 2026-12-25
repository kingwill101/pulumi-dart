import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectAuthPoliciesPasswordRotation({
  /// Whether signing in with email and password is refused, until the password is reset, once the password is older than max_age. Defaults to `false`.
  final pulumi.Input<bool?>? enabled,

  /// How old a password may get, in seconds, from 86400 (one day) to 315360000 (ten years). Defaults to `31536000`.
  final pulumi.Input<int?>? maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'maxAge': ?maxAge};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeInt),
    );
  }
}
