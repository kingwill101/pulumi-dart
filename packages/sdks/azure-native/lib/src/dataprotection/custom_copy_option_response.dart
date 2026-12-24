// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Duration based custom options to copy
class const CustomCopyOptionResponse({
  /// Data copied after given timespan
  final pulumi.Input<String?>? duration,

  /// Type of the specific object - used for deserializing
  /// Expected value is 'CustomCopyOption'.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': ?duration, 'objectType': objectType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
