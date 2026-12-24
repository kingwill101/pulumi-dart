// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message describing a MC Source of type VSphere Scan.
class const VSphereScanResponse({
  /// reference to the corresponding VSphere Scan in MC Source.
  required final pulumi.Input<String> coreSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'coreSource': coreSource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreSource: pulumi.decodeInput(map['coreSource'], pulumi.decodeString),
    );
  }
}
