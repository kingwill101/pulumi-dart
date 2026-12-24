// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentDaprComponentMetadata({
  /// The name of the Metadata configuration item.
  required final pulumi.Input<String> name,

  /// The name of a secret specified in the `secrets` block that contains the value for this metadata configuration item.
  final pulumi.Input<String?>? secretName,

  /// The value for this metadata configuration item.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secretName': ?secretName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
