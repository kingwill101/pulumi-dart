// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DTO object representing compute resource
class const MaterializationComputeResourceResponse({
  /// Specifies the instance type
  final pulumi.Input<String?>? instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceType': ?instanceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
