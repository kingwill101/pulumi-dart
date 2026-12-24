// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema Reference Properties
class const SchemaReferencePropertiesResponse({
  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// Schema Id of schema reference
  required final pulumi.Input<String> schemaId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'schemaId': schemaId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
    );
  }
}
