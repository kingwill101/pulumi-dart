// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedClusterCustomFabricSetting({
  /// Parameter name.
  required final pulumi.Input<String> parameter,

  /// Section name.
  required final pulumi.Input<String> section,

  /// Parameter value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameter': parameter,
      'section': section,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameter: pulumi.decodeInput(map['parameter'], pulumi.decodeString),
      section: pulumi.decodeInput(map['section'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
