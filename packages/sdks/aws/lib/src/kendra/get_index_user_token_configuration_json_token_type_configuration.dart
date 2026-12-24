// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIndexUserTokenConfigurationJsonTokenTypeConfiguration({
  /// Group attribute field.
  required final pulumi.Input<String> groupAttributeField,

  /// User name attribute field.
  required final pulumi.Input<String> userNameAttributeField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupAttributeField': groupAttributeField,
      'userNameAttributeField': userNameAttributeField,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupAttributeField: pulumi.decodeInput(
        map['groupAttributeField'],
        pulumi.decodeString,
      ),
      userNameAttributeField: pulumi.decodeInput(
        map['userNameAttributeField'],
        pulumi.decodeString,
      ),
    );
  }
}
