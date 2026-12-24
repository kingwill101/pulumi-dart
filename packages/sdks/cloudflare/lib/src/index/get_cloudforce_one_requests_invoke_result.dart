// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloudforce_one_requests_result.dart';

/// Result data returned by getCloudforceOneRequests.
class const GetCloudforceOneRequestsInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Retrieve requests completed after this time.
  final String? completedAfter,

  /// Retrieve requests completed before this time.
  final String? completedBefore,

  /// Retrieve requests created after this time.
  final String? createdAfter,

  /// Retrieve requests created before this time.
  final String? createdBefore,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Page number of results.
  final int? page,

  /// Number of results per page.
  final int? perPage,

  /// Requested information from request.
  final String? requestType,

  /// The items returned by the data source
  final List<GetCloudforceOneRequestsResult>? results,

  /// Field to sort results by.
  final String? sortBy,

  /// Sort order (asc or desc).
  /// Available values: "asc", "desc".
  final String? sortOrder,

  /// Request Status.
  /// Available values: "open", "accepted", "reported", "approved", "completed", "declined".
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'completedAfter': ?completedAfter,
      'completedBefore': ?completedBefore,
      'createdAfter': ?createdAfter,
      'createdBefore': ?createdBefore,
      'maxItems': ?maxItems,
      'page': ?page,
      'perPage': ?perPage,
      'requestType': ?requestType,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudforceOneRequestsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sortBy': ?sortBy,
      'sortOrder': ?sortOrder,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      completedAfter: pulumi.decodeOptional(
        map['completedAfter'],
        pulumi.decodeString,
      ),
      completedBefore: pulumi.decodeOptional(
        map['completedBefore'],
        pulumi.decodeString,
      ),
      createdAfter: pulumi.decodeOptional(
        map['createdAfter'],
        pulumi.decodeString,
      ),
      createdBefore: pulumi.decodeOptional(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      page: pulumi.decodeOptional(map['page'], pulumi.decodeInt),
      perPage: pulumi.decodeOptional(map['perPage'], pulumi.decodeInt),
      requestType: pulumi.decodeOptional(
        map['requestType'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudforceOneRequestsResult.fromMap,
        ),
      ),
      sortBy: pulumi.decodeOptional(map['sortBy'], pulumi.decodeString),
      sortOrder: pulumi.decodeOptional(map['sortOrder'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
