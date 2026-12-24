// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_resource_library_categories_get_zero_trust_resource_library_categories_args_doc}
/// Arguments for getZeroTrustResourceLibraryCategories.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_resource_library_categories_get_zero_trust_resource_library_categories_args_doc}
class const GetZeroTrustResourceLibraryCategoriesArgs({
  required final pulumi.Input<String> accountId,

  /// Number of results to return. Defaults to 25; values are clamped to 1–250.
  final pulumi.Input<int?>? limit,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Number of results to skip. Defaults to 0; negative values are clamped to 0. Ignored when `cursor` is provided.
  final pulumi.Input<int?>? offset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'limit': ?limit,
      'maxItems': ?maxItems,
      'offset': ?offset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeInt),
    );
  }
}
