// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailContentPolicyConfigTierConfig({
  /// Name of the topic policy tier. Valid values: `CLASSIC`, `STANDARD`. `STANDARD` requires `crossRegionConfig`.
  required final pulumi.Input<String> tierName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tierName': tierName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tierName: pulumi.decodeInput(map['tierName'], pulumi.decodeString),
    );
  }
}
