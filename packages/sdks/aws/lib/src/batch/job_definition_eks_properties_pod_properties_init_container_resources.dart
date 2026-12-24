// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobDefinitionEksPropertiesPodPropertiesInitContainerResources({
  /// Type and quantity of the resources to reserve for the container. The values vary based on the name that's specified. Limits must be equal to or greater than requests.
  final pulumi.Input<Map<String, String>?>? limits,

  /// Type and quantity of the resources to request for the container. The values vary based on the name that's specified.
  final pulumi.Input<Map<String, String>?>? requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'limits': ?limits, 'requests': ?requests};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeOptionalInput(
        map['limits'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requests: pulumi.decodeOptionalInput(
        map['requests'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
