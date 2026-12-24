// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_amp_get_workspaces_get_workspaces_args_doc}
/// Arguments for getWorkspaces.
/// {@endtemplate}
/// {@macro pulumi_amp_get_workspaces_get_workspaces_args_doc}
class const GetWorkspacesArgs({
  /// Limits results to workspaces with aliases that begin with this value.
  final pulumi.Input<String?>? aliasPrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aliasPrefix': ?aliasPrefix, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasPrefix: pulumi.decodeOptionalInput(
        map['aliasPrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
