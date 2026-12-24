// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Vhd artifact profile.
class const VhdImageArtifactProfileResponse({
  /// Vhd name.
  final pulumi.Input<String?>? vhdName,

  /// Vhd version.
  final pulumi.Input<String?>? vhdVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vhdName': ?vhdName, 'vhdVersion': ?vhdVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vhdName: pulumi.decodeOptionalInput(map['vhdName'], pulumi.decodeString),
      vhdVersion: pulumi.decodeOptionalInput(
        map['vhdVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
