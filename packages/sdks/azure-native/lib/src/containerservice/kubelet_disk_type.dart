import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the placement of emptyDir volumes, container runtime data root, and Kubelet ephemeral storage.
enum KubeletDiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOS("OS"),
  valueTemporary("Temporary");

  static KubeletDiskType fromValue(String value) => switch (value) {
    "OS" => .valueOS,
    "Temporary" => .valueTemporary,
    _ => throw ArgumentError('Unknown KubeletDiskType value: $value'),
  };
}
