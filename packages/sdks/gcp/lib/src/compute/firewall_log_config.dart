// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallLogConfig({
  /// This field denotes whether to include or exclude metadata for firewall logs.
  /// Possible values are: `EXCLUDE_ALL_METADATA`, `INCLUDE_ALL_METADATA`.
  required final pulumi.Input<String> metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metadata': metadata};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeInput(map['metadata'], pulumi.decodeString),
    );
  }
}
