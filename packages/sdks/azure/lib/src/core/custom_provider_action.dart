// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomProviderAction({
  /// Specifies the endpoint of the action.
  required final pulumi.Input<String> endpoint,

  /// Specifies the name of the action.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoint': endpoint, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
