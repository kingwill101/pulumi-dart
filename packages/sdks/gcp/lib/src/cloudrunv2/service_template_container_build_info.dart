// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTemplateContainerBuildInfo({
  /// Entry point of the function when the image is a Cloud Run function.
  final pulumi.Input<String?>? functionTarget,

  /// Source code location of the image.
  final pulumi.Input<String?>? sourceLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionTarget': ?functionTarget,
      'sourceLocation': ?sourceLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionTarget: pulumi.decodeOptionalInput(
        map['functionTarget'],
        pulumi.decodeString,
      ),
      sourceLocation: pulumi.decodeOptionalInput(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
