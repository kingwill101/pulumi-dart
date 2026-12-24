// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LabelingJobInputConfigDataAttributes({
  /// Declares that your content is free of personally identifiable information or adult content. Valid values: `FreeOfPersonallyIdentifiableInformation`, `FreeOfAdultContent`.
  final pulumi.Input<List<String>?>? contentClassifiers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contentClassifiers': ?contentClassifiers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentClassifiers: pulumi.decodeOptionalInput(
        map['contentClassifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
