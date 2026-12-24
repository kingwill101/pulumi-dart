// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DaemonTaskDefinitionContainerDefinitionLinuxParametersTmpf({
  /// Absolute file path where the tmpfs volume is to be mounted.
  required final pulumi.Input<String> containerPath,

  /// List of tmpfs volume mount options.
  final pulumi.Input<List<String>?>? mountOptions,

  /// Maximum size (in MiB) of the tmpfs volume.
  required final pulumi.Input<int> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': containerPath,
      'mountOptions': ?mountOptions,
      'size': size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
    );
  }
}
