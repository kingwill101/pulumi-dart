// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAppWebAppUnit({
  /// Number of units of concurrent connections.
  required final pulumi.Input<int> provisioned,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'provisioned': provisioned};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioned: pulumi.decodeInput(map['provisioned'], pulumi.decodeInt),
    );
  }
}
