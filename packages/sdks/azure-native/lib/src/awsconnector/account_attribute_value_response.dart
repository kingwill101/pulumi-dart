// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AccountAttributeValue
class const AccountAttributeValueResponse({
  /// &lt;p&gt;The value of the attribute.&lt;/p&gt;
  final pulumi.Input<String?>? attributeValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attributeValue': ?attributeValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeValue: pulumi.decodeOptionalInput(
        map['attributeValue'],
        pulumi.decodeString,
      ),
    );
  }
}
