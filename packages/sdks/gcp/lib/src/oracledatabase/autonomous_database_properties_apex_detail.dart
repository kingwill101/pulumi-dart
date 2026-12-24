// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabasePropertiesApexDetail({
  /// The Oracle APEX Application Development version.
  final pulumi.Input<String?>? apexVersion,

  /// The Oracle REST Data Services (ORDS) version.
  final pulumi.Input<String?>? ordsVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apexVersion': ?apexVersion,
      'ordsVersion': ?ordsVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apexVersion: pulumi.decodeOptionalInput(
        map['apexVersion'],
        pulumi.decodeString,
      ),
      ordsVersion: pulumi.decodeOptionalInput(
        map['ordsVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
