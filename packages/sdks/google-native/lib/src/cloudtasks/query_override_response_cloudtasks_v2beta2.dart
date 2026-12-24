// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// QueryOverride. Query message defines query override for HTTP targets.
class const QueryOverrideResponseCloudtasksV2beta2({
  /// The query parameters (e.g., qparam1=123&qparam2=456). Default is an empty string.
  required final pulumi.Input<String> queryParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'queryParams': queryParams};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryParams: pulumi.decodeInput(map['queryParams'], pulumi.decodeString),
    );
  }
}
