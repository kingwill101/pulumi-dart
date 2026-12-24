// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_access_tag_zero_trust_access_tag_args_doc}
/// The set of arguments for ZeroTrustAccessTag.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_tag_zero_trust_access_tag_args_doc}
class const ZeroTrustAccessTagArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// The name of the tag
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
