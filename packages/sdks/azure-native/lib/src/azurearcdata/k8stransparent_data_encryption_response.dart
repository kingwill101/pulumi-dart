// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Transparent data encryption information.
class const K8stransparentDataEncryptionResponse({
  /// Transparent data encryption mode. Can be Service Managed, Customer managed or disabled
  final pulumi.Input<String?>? mode,

  /// Protector secret for customer managed Transparent data encryption mode
  final pulumi.Input<String?>? protectorSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'protectorSecret': ?protectorSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      protectorSecret: pulumi.decodeOptionalInput(
        map['protectorSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
