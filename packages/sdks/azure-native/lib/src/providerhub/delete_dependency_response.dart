// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeleteDependencyResponse({
  /// Linked property.
  final pulumi.Input<String?>? linkedProperty,

  /// Linked type.
  final pulumi.Input<String?>? linkedType,

  /// Required features.
  final pulumi.Input<List<String>?>? requiredFeatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedProperty': ?linkedProperty,
      'linkedType': ?linkedType,
      'requiredFeatures': ?requiredFeatures,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedProperty: pulumi.decodeOptionalInput(
        map['linkedProperty'],
        pulumi.decodeString,
      ),
      linkedType: pulumi.decodeOptionalInput(
        map['linkedType'],
        pulumi.decodeString,
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
