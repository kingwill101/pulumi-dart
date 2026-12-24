// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventActionEventRevisionPublished({
  /// The ID of the data set to monitor for revision publications.
  /// Changing this value will recreate the resource.
  required final pulumi.Input<String> dataSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataSetId': dataSetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSetId: pulumi.decodeInput(map['dataSetId'], pulumi.decodeString),
    );
  }
}
