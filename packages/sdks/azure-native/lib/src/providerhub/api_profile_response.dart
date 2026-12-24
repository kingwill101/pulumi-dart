// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiProfileResponse({
  /// Api version.
  final pulumi.Input<String?>? apiVersion,

  /// Profile version.
  final pulumi.Input<String?>? profileVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'profileVersion': ?profileVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      profileVersion: pulumi.decodeOptionalInput(
        map['profileVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
