// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotMultipleValuesSetting({
  /// Whether a slot can return multiple values. When `true`, the slot may return more than one value in a response. When `false`, the slot returns only a single value. Multi-value slots are only available in the `en-US` locale.
  final pulumi.Input<bool?>? allowMultipleValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowMultipleValues': ?allowMultipleValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowMultipleValues: pulumi.decodeOptionalInput(
        map['allowMultipleValues'],
        pulumi.decodeBool,
      ),
    );
  }
}
