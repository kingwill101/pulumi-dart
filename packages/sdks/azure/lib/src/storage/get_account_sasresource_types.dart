// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountSASResourceTypes({
  /// Should permission be granted to the container?
  required final pulumi.Input<bool> container,

  /// Should permission be granted only to a specific object?
  required final pulumi.Input<bool> object_,

  /// Should permission be granted to the entire service?
  required final pulumi.Input<bool> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': container,
      'object': object_,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeInput(map['container'], pulumi.decodeBool),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeBool),
      service: pulumi.decodeInput(map['service'], pulumi.decodeBool),
    );
  }
}
