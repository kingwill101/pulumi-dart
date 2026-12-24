// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AppArmorProfile defines a pod or container's AppArmor settings.
class const AppArmorProfilePatch({
  /// localhostProfile indicates a profile loaded on the node that should be used. The profile must be preconfigured on the node to work. Must match the loaded name of the profile. Must be set if and only if type is "Localhost".
  final pulumi.Input<String?>? localhostProfile,

  /// type indicates which kind of AppArmor profile will be applied. Valid options are:
  /// Localhost - a profile pre-loaded on the node.
  /// RuntimeDefault - the container runtime's default profile.
  /// Unconfined - no AppArmor enforcement.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localhostProfile': ?localhostProfile,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localhostProfile: pulumi.decodeOptionalInput(
        map['localhostProfile'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
