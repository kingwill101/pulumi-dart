// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkedCustomServiceIntegrationRuntime({
  /// The integration runtime reference to associate with the Data Factory Linked Service.
  required final pulumi.Input<String> name,

  /// A map of parameters to associate with the integration runtime.
  final pulumi.Input<Map<String, String>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'parameters': ?parameters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
