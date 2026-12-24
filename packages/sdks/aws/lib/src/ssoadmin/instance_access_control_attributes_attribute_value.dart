// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceAccessControlAttributesAttributeValue({
  /// The identity source to use when mapping a specified attribute to AWS SSO.
  required final pulumi.Input<List<String>> sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sources': sources};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
