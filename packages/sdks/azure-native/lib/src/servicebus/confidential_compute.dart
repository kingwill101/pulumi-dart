// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfidentialCompute({
  /// Setting to Enable or Disable Confidential Compute
  final pulumi.Input<dynamic>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
    );
  }
}
