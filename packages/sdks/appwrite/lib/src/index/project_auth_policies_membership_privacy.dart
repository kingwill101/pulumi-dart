import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectAuthPoliciesMembershipPrivacy({
  /// Whether members can see when other members last accessed the project. Defaults to `false`.
  final pulumi.Input<bool?>? userAccessedAt,

  /// Whether members can see each other's email address. Defaults to `false`.
  final pulumi.Input<bool?>? userEmail,

  /// Whether members can see each other's user ID. Defaults to `false`.
  final pulumi.Input<bool?>? userId,

  /// Whether members can see if other members have MFA enabled. Defaults to `false`.
  final pulumi.Input<bool?>? userMfa,

  /// Whether members can see each other's name. Defaults to `false`.
  final pulumi.Input<bool?>? userName,

  /// Whether members can see each other's phone number. Defaults to `false`.
  final pulumi.Input<bool?>? userPhone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userAccessedAt': ?userAccessedAt,
      'userEmail': ?userEmail,
      'userId': ?userId,
      'userMfa': ?userMfa,
      'userName': ?userName,
      'userPhone': ?userPhone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userAccessedAt: pulumi.decodeOptionalInput(
        map['userAccessedAt'],
        pulumi.decodeBool,
      ),
      userEmail: pulumi.decodeOptionalInput(
        map['userEmail'],
        pulumi.decodeBool,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeBool),
      userMfa: pulumi.decodeOptionalInput(map['userMfa'], pulumi.decodeBool),
      userName: pulumi.decodeOptionalInput(map['userName'], pulumi.decodeBool),
      userPhone: pulumi.decodeOptionalInput(
        map['userPhone'],
        pulumi.decodeBool,
      ),
    );
  }
}
