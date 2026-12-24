// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_pack_policy_input.dart';

/// {@template pulumi_index_policy_pack_args_doc}
/// The set of arguments for PolicyPack.
/// {@endtemplate}
/// {@macro pulumi_index_policy_pack_args_doc}
class const PolicyPackArgs({
  /// Optional display name. Changing it requires a new versionTag (policy pack versions are immutable in Pulumi Cloud).
  final pulumi.Input<String?>? displayName,

  /// Policy pack name (unique within the org).
  required final pulumi.Input<String> name,

  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Metadata for each policy in the pack.
  final pulumi.Input<List<PolicyPackPolicyInput>?>? policies,

  /// Path to the directory containing the policy pack source. The directory is tarballed and uploaded.
  required final pulumi.Input<String> sourcePath,

  /// Semantic version tag (e.g. "1.0.0"). Versions are immutable; change to publish a new version.
  required final pulumi.Input<String> versionTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'name': name,
      'organization': organization,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyPackPolicyInput>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyPackPolicyInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourcePath': sourcePath,
      'versionTag': versionTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyPackPolicyInput.fromMap),
      ),
      sourcePath: pulumi.decodeInput(map['sourcePath'], pulumi.decodeString),
      versionTag: pulumi.decodeInput(map['versionTag'], pulumi.decodeString),
    );
  }
}
