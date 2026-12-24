// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Stream governance configuration
class const StreamGovernanceConfigResponse({
  /// Stream governance configuration
  final pulumi.Input<String?>? package,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'package': ?package};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      package: pulumi.decodeOptionalInput(map['package'], pulumi.decodeString),
    );
  }
}
