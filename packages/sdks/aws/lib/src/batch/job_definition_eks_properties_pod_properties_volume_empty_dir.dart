// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobDefinitionEksPropertiesPodPropertiesVolumeEmptyDir({
  /// Medium to store the volume. The default value is an empty string, which uses the storage of the node.
  final pulumi.Input<String?>? medium,

  /// Maximum size of the volume. By default, there's no maximum size defined.
  required final pulumi.Input<String> sizeLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'medium': ?medium, 'sizeLimit': sizeLimit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      medium: pulumi.decodeOptionalInput(map['medium'], pulumi.decodeString),
      sizeLimit: pulumi.decodeInput(map['sizeLimit'], pulumi.decodeString),
    );
  }
}
