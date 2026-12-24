// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a CORS rule for the Map Account.
class const CorsRuleResponse({
  /// Required if CorsRule element is present. A list of origin domains that will be allowed via CORS, or "*" to allow all domains
  required final pulumi.Input<List<String>> allowedOrigins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedOrigins': allowedOrigins};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
