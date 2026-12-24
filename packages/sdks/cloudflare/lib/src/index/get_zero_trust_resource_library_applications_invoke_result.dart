// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_resource_library_applications_result.dart';

/// Result data returned by getZeroTrustResourceLibraryApplications.
class const GetZeroTrustResourceLibraryApplicationsInvokeResult({
  final String? accountId,

  /// Return only the listed properties on each application, as a comma-separated list.
  /// Use this to keep responses small when you only need part of each application, for
  /// example populating a picker with `fields=id,name` instead of downloading every
  /// hostname and IP subnet.
  final String? fields,
  final String? filter,
  final int? limit,
  final String? lookup,
  final int? maxItems,
  final int? offset,
  final String? orderBy,
  final List<GetZeroTrustResourceLibraryApplicationsResult>? results,
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'fields': ?fields,
      'filter': ?filter,
      'limit': ?limit,
      'lookup': ?lookup,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'orderBy': ?orderBy,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustResourceLibraryApplicationsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      fields: pulumi.decodeOptional(map['fields'], pulumi.decodeString),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      limit: pulumi.decodeOptional(map['limit'], pulumi.decodeInt),
      lookup: pulumi.decodeOptional(map['lookup'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      offset: pulumi.decodeOptional(map['offset'], pulumi.decodeInt),
      orderBy: pulumi.decodeOptional(map['orderBy'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustResourceLibraryApplicationsResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
