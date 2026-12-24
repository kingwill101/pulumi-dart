// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMInstantRestoreResourceGroup({
  /// The prefix for the `instantRestoreResourceGroup` name.
  required final pulumi.Input<String> prefix,

  /// The suffix for the `instantRestoreResourceGroup` name.
  final pulumi.Input<String?>? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prefix': prefix, 'suffix': ?suffix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      suffix: pulumi.decodeOptionalInput(map['suffix'], pulumi.decodeString),
    );
  }
}
