// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A bug found in the Dataflow SDK.
class const SdkBugResponse({
  /// How severe the SDK bug is.
  required final pulumi.Input<String> severity,

  /// Describes the impact of this SDK bug.
  required final pulumi.Input<String> type,

  /// Link to more information on the bug.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'severity': severity, 'type': type, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
