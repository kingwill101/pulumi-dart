// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_dlp_data_tag_zero_trust_dlp_data_tag_args_doc}
/// The set of arguments for ZeroTrustDlpDataTag.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_data_tag_zero_trust_dlp_data_tag_args_doc}
class const ZeroTrustDlpDataTagArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> categoryId,
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'categoryId': categoryId,
      'description': ?description,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      categoryId: pulumi.decodeInput(map['categoryId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
