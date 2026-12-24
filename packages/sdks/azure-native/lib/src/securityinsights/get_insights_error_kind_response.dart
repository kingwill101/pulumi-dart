// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GetInsights Query Errors.
class const GetInsightsErrorKindResponse({
  /// the error message
  required final pulumi.Input<String> errorMessage,

  /// the query kind
  required final pulumi.Input<String> kind,

  /// the query id
  final pulumi.Input<String?>? queryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': errorMessage,
      'kind': kind,
      'queryId': ?queryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      queryId: pulumi.decodeOptionalInput(map['queryId'], pulumi.decodeString),
    );
  }
}
