// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CloudinitDisk resources.
class const CloudinitDiskState({
  /// Cloud-init meta-data content (usually YAML)
  final pulumi.Input<String?>? metaData,

  /// Name for this cloud-init disk resource
  final pulumi.Input<String?>? name,

  /// Cloud-init network configuration (optional, usually YAML)
  final pulumi.Input<String?>? networkConfig,

  /// Full path to the generated ISO file
  final pulumi.Input<String?>? path,

  /// Size of the ISO file in bytes
  final pulumi.Input<double?>? size,

  /// Cloud-init user-data content (usually YAML)
  final pulumi.Input<String?>? userData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metaData': ?metaData,
      'name': ?name,
      'networkConfig': ?networkConfig,
      'path': ?path,
      'size': ?size,
      'userData': ?userData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metaData: pulumi.decodeOptionalInput(
        map['metaData'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalInput(
        map['networkConfig'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
    );
  }
}
