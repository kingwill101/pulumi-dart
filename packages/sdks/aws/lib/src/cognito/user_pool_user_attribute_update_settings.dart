// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolUserAttributeUpdateSettings({
  /// A list of attributes requiring verification before update. If set, the provided value(s) must also be set in `autoVerifiedAttributes`. Valid values: `email`, `phoneNumber`.
  required final pulumi.Input<List<String>>
  attributesRequireVerificationBeforeUpdates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributesRequireVerificationBeforeUpdates':
          attributesRequireVerificationBeforeUpdates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributesRequireVerificationBeforeUpdates: pulumi.decodeInput(
        map['attributesRequireVerificationBeforeUpdates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
