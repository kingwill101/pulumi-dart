// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionEksPropertyPodPropertyInitContainerResource({
  /// Type and quantity of the resources to reserve for the container.
  required final pulumi.Input<Map<String, String>> limits,

  /// Type and quantity of the resources to request for the container.
  required final pulumi.Input<Map<String, String>> requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'limits': limits, 'requests': requests};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeInput(
        map['limits'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requests: pulumi.decodeInput(
        map['requests'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
