// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpCustomProfileSharedEntryConfidence({
  /// Indicates whether this entry has AI remote service validation.
  required final pulumi.Input<bool> aiContextAvailable,

  /// Indicates whether this entry has any form of validation that is not an AI remote service.
  required final pulumi.Input<bool> available,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiContextAvailable': aiContextAvailable,
      'available': available,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiContextAvailable: pulumi.decodeInput(
        map['aiContextAvailable'],
        pulumi.decodeBool,
      ),
      available: pulumi.decodeInput(map['available'], pulumi.decodeBool),
    );
  }
}
