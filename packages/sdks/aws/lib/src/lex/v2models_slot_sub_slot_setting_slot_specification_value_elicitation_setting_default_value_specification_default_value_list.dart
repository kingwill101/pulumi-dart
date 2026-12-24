// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingDefaultValueSpecificationDefaultValueList({
  /// Default value to use when a user doesn't provide a value for a slot.
  required final pulumi.Input<String> defaultValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultValue': defaultValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
    );
  }
}
