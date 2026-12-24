// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Preview: Parameter value applied to the aggregation function. This is a preview feature and may be subject to change before final release.
class const Parameter({
  /// A floating-point parameter value.
  final pulumi.Input<double?>? doubleValue,

  /// An integer parameter value.
  final pulumi.Input<String?>? intValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doubleValue': ?doubleValue,
      'intValue': ?intValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doubleValue: pulumi.decodeOptionalInput(
        map['doubleValue'],
        pulumi.decodeNumber,
      ),
      intValue: pulumi.decodeOptionalInput(
        map['intValue'],
        pulumi.decodeString,
      ),
    );
  }
}
