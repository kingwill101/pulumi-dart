// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MetadataFilter label name value pairs that are expected to match corresponding labels presented as metadata to the load balancer.
class const MetadataFilterLabelMatchResponseComputeBeta({
  /// Name of metadata label. The name can have a maximum length of 1024 characters and must be at least 1 character long.
  required final pulumi.Input<String> name,

  /// The value of the label must match the specified value. value can have a maximum length of 1024 characters.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
