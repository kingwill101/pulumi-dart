// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource tag input.
class const UserCreatedResourceTagResponse({
  /// The tag name. Please read for more information: https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/tag-resources#limitations
  final pulumi.Input<String?>? tagName,

  /// The tag value. Please read her for more information: https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/tag-resources#limitations
  final pulumi.Input<String?>? tagValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tagName': ?tagName, 'tagValue': ?tagValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagName: pulumi.decodeOptionalInput(map['tagName'], pulumi.decodeString),
      tagValue: pulumi.decodeOptionalInput(
        map['tagValue'],
        pulumi.decodeString,
      ),
    );
  }
}
