// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrameworkControlScope({
  /// ID of the only AWS resource that you want your control scope to contain.
  required final pulumi.Input<List<String>> complianceResourceIds,

  /// Whether the control scope includes one or more types of resources, such as EFS or RDS.
  required final pulumi.Input<List<String>> complianceResourceTypes,

  /// Tag key-value pair applied to those AWS resources that you want to trigger an evaluation for a rule. A maximum of one key-value pair can be provided.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceResourceIds': complianceResourceIds,
      'complianceResourceTypes': complianceResourceTypes,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceResourceIds: pulumi.decodeInput(
        map['complianceResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      complianceResourceTypes: pulumi.decodeInput(
        map['complianceResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
