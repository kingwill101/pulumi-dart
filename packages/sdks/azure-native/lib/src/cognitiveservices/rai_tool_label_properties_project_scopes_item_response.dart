// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RaiToolLabelPropertiesProjectScopesItemResponse({
  /// Dictionary of label key-value pairs for the project scope.
  required final pulumi.Input<Map<String, String>> labelValues,

  /// Project name to which this scope applies.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelValues': labelValues, 'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelValues: pulumi.decodeInput(
        map['labelValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
