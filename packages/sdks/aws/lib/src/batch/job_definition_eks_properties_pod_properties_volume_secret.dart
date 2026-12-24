// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobDefinitionEksPropertiesPodPropertiesVolumeSecret({
  /// Whether the secret or the secret's keys must be defined.
  final pulumi.Input<bool?>? optional,

  /// Name of the secret. The name must be allowed as a DNS subdomain name.
  required final pulumi.Input<String> secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'optional': ?optional, 'secretName': secretName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optional: pulumi.decodeOptionalInput(map['optional'], pulumi.decodeBool),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
    );
  }
}
