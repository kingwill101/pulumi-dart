// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataRepositoryAssociationS3AutoImportPolicy({
  /// List of file event types to automatically import from the linked S3 bucket. Valid values are `NEW`, `CHANGED`, `DELETED`. Max of 3.
  final pulumi.Input<List<String>?>? events,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'events': ?events};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
