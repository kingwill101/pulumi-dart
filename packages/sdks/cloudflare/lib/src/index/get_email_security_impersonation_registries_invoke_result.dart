// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_impersonation_registries_result.dart';

/// Result data returned by getEmailSecurityImpersonationRegistries.
class const GetEmailSecurityImpersonationRegistriesInvokeResult({
  /// Identifier.
  final String? accountId,

  /// The sorting direction.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Field to sort by.
  /// Available values: "name", "email", "createdAt".
  final String? order,

  /// Available values: "A1S*INTERNAL", "SNOOPY-CASB*OFFICE*365", "SNOOPY-OFFICE*365", "SNOOPY-GOOGLE_DIRECTORY".
  final String? provenance,

  /// The items returned by the data source
  final List<GetEmailSecurityImpersonationRegistriesResult>? results,

  /// Search term for filtering records. Behavior may change.
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'order': ?order,
      'provenance': ?provenance,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailSecurityImpersonationRegistriesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      provenance: pulumi.decodeOptional(map['provenance'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailSecurityImpersonationRegistriesResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
