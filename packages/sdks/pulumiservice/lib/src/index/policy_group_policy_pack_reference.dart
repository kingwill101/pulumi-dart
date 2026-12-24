// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A reference to a policy pack within a policy group.
class const PolicyGroupPolicyPackReference({
  /// Optional configuration for the policy pack. The special key `all` sets the default enforcement level for every policy in the pack; per-policy entries override it.
  final pulumi.Input<Map<String, dynamic>?>? config,

  /// The display name of the policy pack.
  final pulumi.Input<String?>? displayName,

  /// The name of the policy pack.
  required final pulumi.Input<String> name,

  /// The server-derived numeric version of the policy pack. This is output-only; use `versionTag` to pin a specific version.
  final pulumi.Input<double?>? version,

  /// The version tag of the policy pack.
  final pulumi.Input<String?>? versionTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config,
      'displayName': ?displayName,
      'name': name,
      'version': ?version,
      'versionTag': ?versionTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeNumber),
      versionTag: pulumi.decodeOptionalInput(
        map['versionTag'],
        pulumi.decodeString,
      ),
    );
  }
}
