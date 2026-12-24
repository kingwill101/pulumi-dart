import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemTarget({
  /// Configures the directory path for the target where the filesystem is mounted.
  required final pulumi.Input<String> dir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dir': dir};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(dir: pulumi.decodeInput(map['dir'], pulumi.decodeString));
  }
}
