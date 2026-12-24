// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is the executed Validation.
class const ExecutedValidationResponse({
  /// This property specifies the starting timestamp.
  final pulumi.Input<String?>? executionTime,

  /// This property specifies the status of the validationProfile of the image version.
  required final pulumi.Input<String> status,

  /// This property specifies the type of image version validation.
  final pulumi.Input<String?>? type,

  /// This property specifies the valid version of the validation.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionTime': ?executionTime,
      'status': status,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionTime: pulumi.decodeOptionalInput(
        map['executionTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
