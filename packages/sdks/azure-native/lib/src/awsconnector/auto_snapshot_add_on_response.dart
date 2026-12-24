// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AutoSnapshotAddOn
class const AutoSnapshotAddOnResponse({
  /// The daily time when an automatic snapshot will be created.
  final pulumi.Input<String?>? snapshotTimeOfDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snapshotTimeOfDay': ?snapshotTimeOfDay};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotTimeOfDay: pulumi.decodeOptionalInput(
        map['snapshotTimeOfDay'],
        pulumi.decodeString,
      ),
    );
  }
}
