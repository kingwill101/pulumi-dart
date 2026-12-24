// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobDefinitionEksPropertiesPodPropertiesMetadata({
  /// Key-value pairs used to identify, sort, and organize kubernetes resources.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': ?labels};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
