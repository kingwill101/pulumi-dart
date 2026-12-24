// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLogDataProtectionPolicyDocumentConfigurationCustomDataIdentifier({
  /// Name of the custom data identifier
  required final pulumi.Input<String> name,

  /// Regular expression to match sensitive data
  required final pulumi.Input<String> regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'regex': regex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regex: pulumi.decodeInput(map['regex'], pulumi.decodeString),
    );
  }
}
