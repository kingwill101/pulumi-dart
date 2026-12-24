// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_cloudforce_one_request_message_get_cloudforce_one_request_message_args_doc}
/// Arguments for getCloudforceOneRequestMessage.
/// {@endtemplate}
/// {@macro pulumi_index_get_cloudforce_one_request_message_get_cloudforce_one_request_message_args_doc}
class const GetCloudforceOneRequestMessageArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Retrieve mes  ges created after this time.
  final pulumi.Input<String?>? after,

  /// Retrieve messages created before this time.
  final pulumi.Input<String?>? before,

  /// Page number of results.
  required final pulumi.Input<int> page,

  /// Number of results per page.
  required final pulumi.Input<int> perPage,

  /// UUID.
  required final pulumi.Input<String> requestId,

  /// Field to sort results by.
  final pulumi.Input<String?>? sortBy,

  /// Sort order (asc or desc).
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'after': ?after,
      'before': ?before,
      'page': page,
      'perPage': perPage,
      'requestId': requestId,
      'sortBy': ?sortBy,
      'sortOrder': ?sortOrder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      after: pulumi.decodeOptionalInput(map['after'], pulumi.decodeString),
      before: pulumi.decodeOptionalInput(map['before'], pulumi.decodeString),
      page: pulumi.decodeInput(map['page'], pulumi.decodeInt),
      perPage: pulumi.decodeInput(map['perPage'], pulumi.decodeInt),
      requestId: pulumi.decodeInput(map['requestId'], pulumi.decodeString),
      sortBy: pulumi.decodeOptionalInput(map['sortBy'], pulumi.decodeString),
      sortOrder: pulumi.decodeOptionalInput(
        map['sortOrder'],
        pulumi.decodeString,
      ),
    );
  }
}
