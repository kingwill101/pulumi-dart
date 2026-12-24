// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamRuleSetObjectFilterSourceObjectIdentifierSalesforceIdentifier({
  /// The Salesforce object name.
  required final pulumi.Input<String> objectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectName': objectName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectName: pulumi.decodeInput(map['objectName'], pulumi.decodeString),
    );
  }
}
