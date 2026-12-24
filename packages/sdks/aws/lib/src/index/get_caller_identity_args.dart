// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_caller_identity_get_caller_identity_args_doc}
/// Arguments for getCallerIdentity.
/// {@endtemplate}
/// {@macro pulumi_index_get_caller_identity_get_caller_identity_args_doc}
class const GetCallerIdentityArgs({
  /// Account ID number of the account that owns or contains the calling entity.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
