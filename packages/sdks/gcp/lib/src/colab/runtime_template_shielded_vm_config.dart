// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuntimeTemplateShieldedVmConfig({
  /// Enables secure boot for the runtime.
  final pulumi.Input<bool?>? enableSecureBoot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableSecureBoot': ?enableSecureBoot};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSecureBoot: pulumi.decodeOptionalInput(
        map['enableSecureBoot'],
        pulumi.decodeBool,
      ),
    );
  }
}
