// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_organization_exclusion_args_doc}
/// Arguments for getOrganizationExclusion.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_organization_exclusion_args_doc}
class const GetOrganizationExclusionArgs({
  required final pulumi.Input<String> exclusionId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionId': exclusionId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionId: pulumi.decodeInput(map['exclusionId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
