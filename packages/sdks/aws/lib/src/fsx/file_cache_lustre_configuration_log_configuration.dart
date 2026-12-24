// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FileCacheLustreConfigurationLogConfiguration({
  /// ARN of the destination that receives the logs.
  final pulumi.Input<String?>? destination,

  /// Level of logging that Lustre logs write to the destination.
  final pulumi.Input<String?>? level,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destination': ?destination, 'level': ?level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
    );
  }
}
