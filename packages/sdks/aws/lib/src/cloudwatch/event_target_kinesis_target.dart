// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventTargetKinesisTarget({
  /// The JSON path to be extracted from the event and used as the partition key.
  final pulumi.Input<String?>? partitionKeyPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partitionKeyPath': ?partitionKeyPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionKeyPath: pulumi.decodeOptionalInput(
        map['partitionKeyPath'],
        pulumi.decodeString,
      ),
    );
  }
}
