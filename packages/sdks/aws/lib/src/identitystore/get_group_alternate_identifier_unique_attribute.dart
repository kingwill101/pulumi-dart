// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupAlternateIdentifierUniqueAttribute({
  /// Attribute path that is used to specify which attribute name to search. For example: `DisplayName`. Refer to the [Group data type](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html).
  required final pulumi.Input<String> attributePath,

  /// Value for an attribute.
  required final pulumi.Input<String> attributeValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributePath': attributePath,
      'attributeValue': attributeValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributePath: pulumi.decodeInput(
        map['attributePath'],
        pulumi.decodeString,
      ),
      attributeValue: pulumi.decodeInput(
        map['attributeValue'],
        pulumi.decodeString,
      ),
    );
  }
}
