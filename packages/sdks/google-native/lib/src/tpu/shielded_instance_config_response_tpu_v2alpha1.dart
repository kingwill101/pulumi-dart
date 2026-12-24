// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of Shielded Instance options.
class const ShieldedInstanceConfigResponseTpuV2alpha1({
  /// Defines whether the instance has Secure Boot enabled.
  required final pulumi.Input<bool> enableSecureBoot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableSecureBoot': enableSecureBoot};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSecureBoot: pulumi.decodeInput(
        map['enableSecureBoot'],
        pulumi.decodeBool,
      ),
    );
  }
}
