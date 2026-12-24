// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionSnapStart({
  /// When to apply snap start optimization. Valid value: `PublishedVersions`.
  required final pulumi.Input<String> applyOn,

  /// Optimization status of the snap start configuration. Valid values are `On` and `Off`.
  final pulumi.Input<String?>? optimizationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyOn': applyOn,
      'optimizationStatus': ?optimizationStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyOn: pulumi.decodeInput(map['applyOn'], pulumi.decodeString),
      optimizationStatus: pulumi.decodeOptionalInput(
        map['optimizationStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
