// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecContainerSpecPrivilegesCredentialSpec({
  /// Load credential spec from this file
  final pulumi.Input<String?>? file,

  /// Load credential spec from this value in the Windows registry
  final pulumi.Input<String?>? registry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'file': ?file, 'registry': ?registry};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      registry: pulumi.decodeOptionalInput(
        map['registry'],
        pulumi.decodeString,
      ),
    );
  }
}
