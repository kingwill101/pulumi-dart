// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_resource_library_applications_get_zero_trust_resource_library_applications_args_doc}
/// Arguments for getZeroTrustResourceLibraryApplications.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_resource_library_applications_get_zero_trust_resource_library_applications_args_doc}
class const GetZeroTrustResourceLibraryApplicationsArgs({
  required final pulumi.Input<String> accountId,

  /// Return only the listed properties on each application, as a comma-separated list.
  /// Use this to keep responses small when you only need part of each application, for
  /// example populating a picker with `fields=id,name` instead of downloading every
  /// hostname and IP subnet.
  final pulumi.Input<String?>? fields,
  final pulumi.Input<String?>? filter,
  final pulumi.Input<int?>? limit,
  final pulumi.Input<String?>? lookup,
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<int?>? offset,
  final pulumi.Input<String?>? orderBy,
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'fields': ?fields,
      'filter': ?filter,
      'limit': ?limit,
      'lookup': ?lookup,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'orderBy': ?orderBy,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      fields: pulumi.decodeOptionalInput(map['fields'], pulumi.decodeString),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      lookup: pulumi.decodeOptionalInput(map['lookup'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeInt),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
