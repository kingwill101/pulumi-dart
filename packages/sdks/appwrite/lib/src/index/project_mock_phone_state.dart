import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProjectMockPhone resources.
class const ProjectMockPhoneState({
  /// When the mock number was added.
  final pulumi.Input<String?>? createdAt,

  /// The phone number in E.164 format, such as `+15555550100`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? number,

  /// The six-digit code that signs in with this number.
  final pulumi.Input<String?>? otp,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// When the mock number's code was last changed.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'number': ?number,
      'otp': ?otp,
      'projectId': ?projectId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      number: pulumi.decodeOptionalInput(map['number'], pulumi.decodeString),
      otp: pulumi.decodeOptionalInput(map['otp'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
