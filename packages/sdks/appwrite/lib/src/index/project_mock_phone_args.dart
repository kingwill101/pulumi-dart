import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_mock_phone_project_mock_phone_args_doc}
/// The set of arguments for ProjectMockPhone.
/// {@endtemplate}
/// {@macro pulumi_index_project_mock_phone_project_mock_phone_args_doc}
class const ProjectMockPhoneArgs({
  /// The phone number in E.164 format, such as `+15555550100`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> number,

  /// The six-digit code that signs in with this number.
  required final pulumi.Input<String> otp,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'number': number,
      'otp': otp,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      number: pulumi.decodeInput(map['number'], pulumi.decodeString),
      otp: pulumi.decodeInput(map['otp'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
