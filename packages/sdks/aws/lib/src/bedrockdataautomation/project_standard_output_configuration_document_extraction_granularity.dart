// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectStandardOutputConfigurationDocumentExtractionGranularity({
  /// Set of granularity levels. Valid values: `DOCUMENT`, `PAGE`, `ELEMENT`, `WORD`, `LINE`.
  final pulumi.Input<List<String>?>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'types': ?types};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
