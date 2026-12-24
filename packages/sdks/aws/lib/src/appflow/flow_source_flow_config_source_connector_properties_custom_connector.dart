// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowSourceFlowConfigSourceConnectorPropertiesCustomConnector({
  final pulumi.Input<Map<String, String>?>? customProperties,
  required final pulumi.Input<String> entityName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': ?customProperties,
      'entityName': entityName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entityName: pulumi.decodeInput(map['entityName'], pulumi.decodeString),
    );
  }
}
