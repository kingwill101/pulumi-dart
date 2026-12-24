// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_policy_pack_args_doc}
/// Arguments for getPolicyPack.
/// {@endtemplate}
/// {@macro pulumi_index_get_policy_pack_args_doc}
class const GetPolicyPackArgs({
  /// The name of the Pulumi organization.
  required final pulumi.Input<String> organizationName,

  /// The name of the policy pack.
  required final pulumi.Input<String> policyPackName,

  /// The version tag of the policy pack, for example `1.4.1`, as shown in Pulumi Cloud. If not specified, returns the latest version.
  final pulumi.Input<String?>? versionTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationName': organizationName,
      'policyPackName': policyPackName,
      'versionTag': ?versionTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      policyPackName: pulumi.decodeInput(
        map['policyPackName'],
        pulumi.decodeString,
      ),
      versionTag: pulumi.decodeOptionalInput(
        map['versionTag'],
        pulumi.decodeString,
      ),
    );
  }
}
