// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerLakeFormationConfiguration({
  /// Required for cross account crawls. For same account crawls as the target data, this can omitted.
  final pulumi.Input<String?>? accountId,

  /// Whether to use Lake Formation credentials for the crawler instead of the IAM role credentials.
  final pulumi.Input<bool?>? useLakeFormationCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'useLakeFormationCredentials': ?useLakeFormationCredentials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      useLakeFormationCredentials: pulumi.decodeOptionalInput(
        map['useLakeFormationCredentials'],
        pulumi.decodeBool,
      ),
    );
  }
}
