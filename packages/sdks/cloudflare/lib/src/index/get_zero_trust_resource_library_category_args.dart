// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_resource_library_category_get_zero_trust_resource_library_category_args_doc}
/// Arguments for getZeroTrustResourceLibraryCategory.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_resource_library_category_get_zero_trust_resource_library_category_args_doc}
class const GetZeroTrustResourceLibraryCategoryArgs({
  required final pulumi.Input<String> accountId,

  /// Numeric identifier for an application category.
  required final pulumi.Input<int> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
    );
  }
}
