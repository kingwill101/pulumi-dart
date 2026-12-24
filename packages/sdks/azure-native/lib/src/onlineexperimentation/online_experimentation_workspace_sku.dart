// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU (Stock Keeping Unit) assigned to this resource.
class const OnlineExperimentationWorkspaceSku({
  /// The name of the SKU. Ex - F0, P0. It is typically a letter+number code
  required final pulumi.Input<dynamic> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], (value) => value));
  }
}
