// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of Display Device options
class const DisplayDeviceComputeBeta({
  /// Defines whether the instance has Display enabled.
  final pulumi.Input<bool?>? enableDisplay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableDisplay': ?enableDisplay};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableDisplay: pulumi.decodeOptionalInput(
        map['enableDisplay'],
        pulumi.decodeBool,
      ),
    );
  }
}
