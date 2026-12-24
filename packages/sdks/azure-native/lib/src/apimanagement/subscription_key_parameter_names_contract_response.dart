// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subscription key parameter names details.
class const SubscriptionKeyParameterNamesContractResponse({
  /// Subscription key header name.
  final pulumi.Input<String?>? header,

  /// Subscription key query string parameter name.
  final pulumi.Input<String?>? query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'header': ?header, 'query': ?query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeOptionalInput(map['header'], pulumi.decodeString),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
    );
  }
}
