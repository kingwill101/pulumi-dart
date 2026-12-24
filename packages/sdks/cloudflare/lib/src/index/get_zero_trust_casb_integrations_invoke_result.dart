// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_integrations_result.dart';

/// Result data returned by getZeroTrustCasbIntegrations.
class const GetZeroTrustCasbIntegrationsInvokeResult({
  final String? accountId,

  /// Filter by application/vendor (e.g., GOOGLE*WORKSPACE, MICROSOFT*INTERNAL).
  final String? application,

  /// Direction to order results.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Filter by DLP enabled status (true/false).
  final bool? dlpEnabled,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Field to order results by.
  /// Available values: "application", "created", "name", "status".
  final String? order,

  /// Page number within the paginated result set.
  final int? page,

  /// Number of results per page.
  final int? pageSize,

  /// The items returned by the data source
  final List<GetZeroTrustCasbIntegrationsResult>? results,

  /// Search integrations by name or application.
  final String? search,

  /// Filter by integration status.
  /// Available values: "Healthy", "Initializing", "Offline", "Unhealthy".
  final String? status,

  /// Filter by one enabled use case (for example, casb or ces).
  final String? useCases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'application': ?application,
      'direction': ?direction,
      'dlpEnabled': ?dlpEnabled,
      'maxItems': ?maxItems,
      'order': ?order,
      'page': ?page,
      'pageSize': ?pageSize,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCasbIntegrationsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
      'status': ?status,
      'useCases': ?useCases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      application: pulumi.decodeOptional(
        map['application'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      dlpEnabled: pulumi.decodeOptional(map['dlpEnabled'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      page: pulumi.decodeOptional(map['page'], pulumi.decodeInt),
      pageSize: pulumi.decodeOptional(map['pageSize'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCasbIntegrationsResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      useCases: pulumi.decodeOptional(map['useCases'], pulumi.decodeString),
    );
  }
}
