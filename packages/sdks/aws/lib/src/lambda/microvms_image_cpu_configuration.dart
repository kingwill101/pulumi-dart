// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MicrovmsImageCpuConfiguration({
  /// CPU architecture for the MicroVM. Valid values are `x8664` and `arm64`.
  required final pulumi.Input<String> architecture,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'architecture': architecture};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
    );
  }
}
