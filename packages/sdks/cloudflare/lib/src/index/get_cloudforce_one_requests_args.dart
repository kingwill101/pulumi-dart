// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_cloudforce_one_requests_get_cloudforce_one_requests_args_doc}
/// Arguments for getCloudforceOneRequests.
/// {@endtemplate}
/// {@macro pulumi_index_get_cloudforce_one_requests_get_cloudforce_one_requests_args_doc}
class const GetCloudforceOneRequestsArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Retrieve requests completed after this time.
  final pulumi.Input<String?>? completedAfter,

  /// Retrieve requests completed before this time.
  final pulumi.Input<String?>? completedBefore,

  /// Retrieve requests created after this time.
  final pulumi.Input<String?>? createdAfter,

  /// Retrieve requests created before this time.
  final pulumi.Input<String?>? createdBefore,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Page number of results.
  required final pulumi.Input<int> page,

  /// Number of results per page.
  required final pulumi.Input<int> perPage,

  /// Requested information from request.
  final pulumi.Input<String?>? requestType,

  /// Field to sort results by.
  final pulumi.Input<String?>? sortBy,

  /// Sort order (asc or desc).
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? sortOrder,

  /// Request Status.
  /// Available values: "open", "accepted", "reported", "approved", "completed", "declined".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'completedAfter': ?completedAfter,
      'completedBefore': ?completedBefore,
      'createdAfter': ?createdAfter,
      'createdBefore': ?createdBefore,
      'maxItems': ?maxItems,
      'page': page,
      'perPage': perPage,
      'requestType': ?requestType,
      'sortBy': ?sortBy,
      'sortOrder': ?sortOrder,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      completedAfter: pulumi.decodeOptionalInput(
        map['completedAfter'],
        pulumi.decodeString,
      ),
      completedBefore: pulumi.decodeOptionalInput(
        map['completedBefore'],
        pulumi.decodeString,
      ),
      createdAfter: pulumi.decodeOptionalInput(
        map['createdAfter'],
        pulumi.decodeString,
      ),
      createdBefore: pulumi.decodeOptionalInput(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      page: pulumi.decodeInput(map['page'], pulumi.decodeInt),
      perPage: pulumi.decodeInput(map['perPage'], pulumi.decodeInt),
      requestType: pulumi.decodeOptionalInput(
        map['requestType'],
        pulumi.decodeString,
      ),
      sortBy: pulumi.decodeOptionalInput(map['sortBy'], pulumi.decodeString),
      sortOrder: pulumi.decodeOptionalInput(
        map['sortOrder'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
