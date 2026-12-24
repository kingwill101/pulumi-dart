// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Stream governance configuration
class const StreamGovernanceConfig({
  /// Stream governance configuration
  final pulumi.Input<dynamic>? package,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'package': ?package};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      package: pulumi.decodeOptionalInput(map['package'], (value) => value),
    );
  }
}
