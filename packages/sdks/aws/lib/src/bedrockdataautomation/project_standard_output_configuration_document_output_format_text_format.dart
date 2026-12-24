// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectStandardOutputConfigurationDocumentOutputFormatTextFormat({
  /// Set of text formats. Valid values: `PLAIN_TEXT`, `MARKDOWN`, `HTML`, `CSV`.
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
