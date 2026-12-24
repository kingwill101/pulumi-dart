// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectDataDeliveryCloudwatchLogs({
  /// The name of the log group where the project stores evaluation events.
  final pulumi.Input<String?>? logGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroup': ?logGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroup: pulumi.decodeOptionalInput(
        map['logGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
