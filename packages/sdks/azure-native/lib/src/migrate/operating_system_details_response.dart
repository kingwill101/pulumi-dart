// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OperatingSystemDetailsResponse({
  final pulumi.Input<String?>? os,
  final pulumi.Input<String?>? osArchitecture,
  final pulumi.Input<String?>? osName,
  final pulumi.Input<String?>? osVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'os': ?os,
      'osArchitecture': ?osArchitecture,
      'osName': ?osName,
      'osVersion': ?osVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      os: pulumi.decodeOptionalInput(map['os'], pulumi.decodeString),
      osArchitecture: pulumi.decodeOptionalInput(
        map['osArchitecture'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeOptionalInput(map['osName'], pulumi.decodeString),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
