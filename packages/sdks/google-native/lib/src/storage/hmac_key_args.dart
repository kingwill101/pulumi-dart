// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_hmac_key_args_doc}
/// The set of arguments for HmacKey.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_hmac_key_args_doc}
class const HmacKeyArgs({
  final pulumi.Input<String?>? project,

  /// Email address of the service account.
  required final pulumi.Input<String> serviceAccountEmail,

  /// The project to be billed for this request.
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'serviceAccountEmail': serviceAccountEmail,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
