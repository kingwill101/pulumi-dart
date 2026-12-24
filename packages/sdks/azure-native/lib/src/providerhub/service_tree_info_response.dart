// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTreeInfoResponse({
  /// The component id.
  final pulumi.Input<String?>? componentId,

  /// The readiness.
  final pulumi.Input<String?>? readiness,

  /// The service id.
  final pulumi.Input<String?>? serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': ?componentId,
      'readiness': ?readiness,
      'serviceId': ?serviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentId: pulumi.decodeOptionalInput(
        map['componentId'],
        pulumi.decodeString,
      ),
      readiness: pulumi.decodeOptionalInput(
        map['readiness'],
        pulumi.decodeString,
      ),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
    );
  }
}
