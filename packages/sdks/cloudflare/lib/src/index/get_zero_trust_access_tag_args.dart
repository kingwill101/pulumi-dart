// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_tag_get_zero_trust_access_tag_args_doc}
/// Arguments for getZeroTrustAccessTag.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_tag_get_zero_trust_access_tag_args_doc}
class const GetZeroTrustAccessTagArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The name of the tag
  required final pulumi.Input<String> tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'tagName': tagName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      tagName: pulumi.decodeInput(map['tagName'], pulumi.decodeString),
    );
  }
}
