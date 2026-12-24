// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabasesAutonomousDatabasePropertyApexDetail({
  /// The Oracle APEX Application Development version.
  required final pulumi.Input<String> apexVersion,

  /// The Oracle REST Data Services (ORDS) version.
  required final pulumi.Input<String> ordsVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apexVersion': apexVersion,
      'ordsVersion': ordsVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apexVersion: pulumi.decodeInput(map['apexVersion'], pulumi.decodeString),
      ordsVersion: pulumi.decodeInput(map['ordsVersion'], pulumi.decodeString),
    );
  }
}
