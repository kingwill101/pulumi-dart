// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDlpIntegrationEntryConfidence({
  /// Indicates whether this entry has AI remote service validation.
  final pulumi.Input<bool?>? aiContextAvailable,

  /// Indicates whether this entry has any form of validation that is not an AI remote service.
  final pulumi.Input<bool?>? available,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiContextAvailable': ?aiContextAvailable,
      'available': ?available,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiContextAvailable: pulumi.decodeOptionalInput(
        map['aiContextAvailable'],
        pulumi.decodeBool,
      ),
      available: pulumi.decodeOptionalInput(
        map['available'],
        pulumi.decodeBool,
      ),
    );
  }
}
