// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP addresses of callers that are allowed to use the key.
class const ServerKeyRestrictionsResponse({
  /// A list of the caller IP addresses that are allowed to make API calls with this key.
  required final pulumi.Input<List<String>> allowedIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedIps': allowedIps};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIps: pulumi.decodeInput(
        map['allowedIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
