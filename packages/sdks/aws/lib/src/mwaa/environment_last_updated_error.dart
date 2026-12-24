// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentLastUpdatedError({
  /// Error code of the last update error.
  final pulumi.Input<String?>? errorCode,

  /// Error message of the last update error.
  final pulumi.Input<String?>? errorMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
