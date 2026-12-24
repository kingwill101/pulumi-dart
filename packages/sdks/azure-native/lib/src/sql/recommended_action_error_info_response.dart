// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains error information for an Azure SQL Database, Server or Elastic Pool Recommended Action.
class const RecommendedActionErrorInfoResponse({
  /// Gets the reason why the recommended action was put to error state. e.g., DatabaseHasQdsOff, IndexAlreadyExists
  required final pulumi.Input<String> errorCode,

  /// Gets whether the error could be ignored and recommended action could be retried. Possible values are: Yes/No
  required final pulumi.Input<String> isRetryable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'isRetryable': isRetryable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      isRetryable: pulumi.decodeInput(map['isRetryable'], pulumi.decodeString),
    );
  }
}
