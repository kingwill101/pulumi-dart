// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiProfileResponse({
  /// The API version.
  required final pulumi.Input<String> apiVersion,

  /// The profile version.
  required final pulumi.Input<String> profileVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': apiVersion,
      'profileVersion': profileVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      profileVersion: pulumi.decodeInput(
        map['profileVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
