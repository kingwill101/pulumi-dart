// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Time configuration.
class const TimeConfigurationResponse({
  /// Primary NTP server.
  final pulumi.Input<String?>? primaryTimeServer,

  /// Secondary NTP server.
  final pulumi.Input<String?>? secondaryTimeServer,

  /// Time zone.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryTimeServer': ?primaryTimeServer,
      'secondaryTimeServer': ?secondaryTimeServer,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryTimeServer: pulumi.decodeOptionalInput(
        map['primaryTimeServer'],
        pulumi.decodeString,
      ),
      secondaryTimeServer: pulumi.decodeOptionalInput(
        map['secondaryTimeServer'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
