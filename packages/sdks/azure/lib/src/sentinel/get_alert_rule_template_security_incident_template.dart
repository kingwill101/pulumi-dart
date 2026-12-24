// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAlertRuleTemplateSecurityIncidentTemplate({
  /// The description of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<String> description,

  /// The Microsoft Security Service from where the alert will be generated.
  required final pulumi.Input<String> productFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'productFilter': productFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      productFilter: pulumi.decodeInput(
        map['productFilter'],
        pulumi.decodeString,
      ),
    );
  }
}
