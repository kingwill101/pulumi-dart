// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_claims_mapping_policy_claims_mapping_policy_args_doc}
/// The set of arguments for ClaimsMappingPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_claims_mapping_policy_claims_mapping_policy_args_doc}
class const ClaimsMappingPolicyArgs({
  /// The claims mapping policy. This is a JSON formatted string, for which the `jsonencode()` function can be used.
  required final pulumi.Input<List<String>> definitions,

  /// The display name for this Claims Mapping Policy.
  required final pulumi.Input<String> displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitions': definitions,
      'displayName': displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitions: pulumi.decodeInput(
        map['definitions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
    );
  }
}
