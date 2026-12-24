// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobModelPackageConfig({
  /// ARN of the model package group.
  required final pulumi.Input<String> modelPackageGroupArn,

  /// ARN of the source model package.
  final pulumi.Input<String?>? sourceModelPackageArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelPackageGroupArn': modelPackageGroupArn,
      'sourceModelPackageArn': ?sourceModelPackageArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelPackageGroupArn: pulumi.decodeInput(
        map['modelPackageGroupArn'],
        pulumi.decodeString,
      ),
      sourceModelPackageArn: pulumi.decodeOptionalInput(
        map['sourceModelPackageArn'],
        pulumi.decodeString,
      ),
    );
  }
}
