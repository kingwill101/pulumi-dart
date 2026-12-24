// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentDynamicParameter({
  /// The ID of the dynamic parameter.
  required final pulumi.Input<int> dynamicParameterId,

  /// (Output)
  /// The ID of the environment.
  final pulumi.Input<int?>? environmentId,

  /// The value of the dynamic parameter.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicParameterId': dynamicParameterId,
      'environmentId': ?environmentId,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicParameterId: pulumi.decodeInput(
        map['dynamicParameterId'],
        pulumi.decodeInt,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeInt,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
