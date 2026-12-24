// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Holds details about term type and duration.
class const TermTypeDetailsResponse({
  /// Term Commitment Type
  required final pulumi.Input<String> termType,

  /// Duration for the term type.
  required final pulumi.Input<String> termTypeDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'termType': termType,
      'termTypeDuration': termTypeDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      termType: pulumi.decodeInput(map['termType'], pulumi.decodeString),
      termTypeDuration: pulumi.decodeInput(
        map['termTypeDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
