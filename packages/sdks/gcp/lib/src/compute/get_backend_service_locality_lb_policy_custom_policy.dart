// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackendServiceLocalityLbPolicyCustomPolicy({
  /// An optional, arbitrary JSON object with configuration data, understood
  /// by a locally installed custom policy implementation.
  required final pulumi.Input<String> data,

  /// The name of the Backend Service.
  ///
  /// - - -
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': data, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
