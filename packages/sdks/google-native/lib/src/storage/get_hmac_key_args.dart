// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_get_hmac_key_args_doc}
/// Arguments for getHmacKey.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_get_hmac_key_args_doc}
class const GetHmacKeyArgs({
  required final pulumi.Input<String> accessId,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessId': accessId,
      'project': ?project,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessId: pulumi.decodeInput(map['accessId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
