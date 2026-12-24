// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkForwardDriver({
  /// Specifies the model of the forwarding driver.
  final pulumi.Input<String?>? model,

  /// Sets the name of the forwarding driver.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'model': ?model, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
