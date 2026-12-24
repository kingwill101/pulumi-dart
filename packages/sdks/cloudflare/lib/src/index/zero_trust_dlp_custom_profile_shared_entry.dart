// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDlpCustomProfileSharedEntry({
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> entryId,

  /// Available values: "custom", "predefined", "integration", "exact*data", "document*fingerprint".
  required final pulumi.Input<String> entryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'entryId': entryId,
      'entryType': entryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      entryId: pulumi.decodeInput(map['entryId'], pulumi.decodeString),
      entryType: pulumi.decodeInput(map['entryType'], pulumi.decodeString),
    );
  }
}
