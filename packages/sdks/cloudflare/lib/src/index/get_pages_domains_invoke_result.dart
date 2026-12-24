// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_domains_result.dart';

/// Result data returned by getPagesDomains.
class const GetPagesDomainsInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final String? projectName,

  /// The items returned by the data source
  final List<GetPagesDomainsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'projectName': ?projectName,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPagesDomainsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      projectName: pulumi.decodeOptional(
        map['projectName'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetPagesDomainsResult.fromMap),
      ),
    );
  }
}
