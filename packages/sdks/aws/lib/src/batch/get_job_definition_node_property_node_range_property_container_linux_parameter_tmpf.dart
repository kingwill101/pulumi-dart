// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterTmpf({
  /// Path on the container where the host volume is mounted.
  required final pulumi.Input<String> containerPath,

  /// List of tmpfs volume mount options.
  required final pulumi.Input<List<String>> mountOptions,

  /// Size (in MiB) of the tmpfs volume.
  required final pulumi.Input<int> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': containerPath,
      'mountOptions': mountOptions,
      'size': size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      mountOptions: pulumi.decodeInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
    );
  }
}
