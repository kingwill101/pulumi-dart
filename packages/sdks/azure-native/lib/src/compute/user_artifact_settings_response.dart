// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional settings for the VM app that contains the target package and config file name when it is deployed to target VM or VM scale set.
class const UserArtifactSettingsResponse({
  /// Optional. The name to assign the downloaded config file on the VM. This is limited to 4096 characters. If not specified, the config file will be named the Gallery Application name appended with "_config".
  final pulumi.Input<String?>? configFileName,

  /// Optional. The name to assign the downloaded package file on the VM. This is limited to 4096 characters. If not specified, the package file will be named the same as the Gallery Application name.
  final pulumi.Input<String?>? packageFileName,

  /// Optional. The action to be taken with regards to install/update/remove of the gallery application in the event of a reboot.
  final pulumi.Input<String?>? scriptBehaviorAfterReboot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configFileName': ?configFileName,
      'packageFileName': ?packageFileName,
      'scriptBehaviorAfterReboot': ?scriptBehaviorAfterReboot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configFileName: pulumi.decodeOptionalInput(
        map['configFileName'],
        pulumi.decodeString,
      ),
      packageFileName: pulumi.decodeOptionalInput(
        map['packageFileName'],
        pulumi.decodeString,
      ),
      scriptBehaviorAfterReboot: pulumi.decodeOptionalInput(
        map['scriptBehaviorAfterReboot'],
        pulumi.decodeString,
      ),
    );
  }
}
