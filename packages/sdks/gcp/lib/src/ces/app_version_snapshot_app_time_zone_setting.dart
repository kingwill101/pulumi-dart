// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppTimeZoneSetting({
  /// (Output)
  /// The time zone of the app from the time zone database, e.g., America/Los_Angeles, Europe/Paris.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timeZone': ?timeZone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
