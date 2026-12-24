// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of the IoT hub.
class const IotHubDefinitionDescriptionResponse({
  /// weight to apply for a given iot h.
  final pulumi.Input<int?>? allocationWeight,

  /// flag for applying allocationPolicy or not for a given iot hub.
  final pulumi.Input<bool?>? applyAllocationPolicy,

  /// Connection string of the IoT hub.
  required final pulumi.Input<String> connectionString,

  /// ARM region of the IoT hub.
  required final pulumi.Input<String> location,

  /// Host name of the IoT hub.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationWeight': ?allocationWeight,
      'applyAllocationPolicy': ?applyAllocationPolicy,
      'connectionString': connectionString,
      'location': location,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationWeight: pulumi.decodeOptionalInput(
        map['allocationWeight'],
        pulumi.decodeInt,
      ),
      applyAllocationPolicy: pulumi.decodeOptionalInput(
        map['applyAllocationPolicy'],
        pulumi.decodeBool,
      ),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
