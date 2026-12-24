// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkSecurityPerimeterProfile resources.
class const NetworkSecurityPerimeterProfileState({
  /// The name which should be used for this Network Security Perimeter Profile. Changing this forces a new Network Security Perimeter Profile to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Network Security Perimeter within this Profile is created. Changing this forces a new Network Security Perimeter Profile to be created.
  final pulumi.Input<String?>? networkSecurityPerimeterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'networkSecurityPerimeterId': ?networkSecurityPerimeterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSecurityPerimeterId: pulumi.decodeOptionalInput(
        map['networkSecurityPerimeterId'],
        pulumi.decodeString,
      ),
    );
  }
}
