// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Repository branch configuration for PR Annotations.
class const TargetBranchConfigurationResponse({
  /// Configuration of PR Annotations on default branch.
  ///
  /// Enabled - PR Annotations are enabled on the resource's default branch.
  /// Disabled - PR Annotations are disabled on the resource's default branch.
  final pulumi.Input<String?>? annotateDefaultBranch,

  /// Gets or sets branches that should have annotations.
  final pulumi.Input<List<String>?>? branchNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotateDefaultBranch': ?annotateDefaultBranch,
      'branchNames': ?branchNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotateDefaultBranch: pulumi.decodeOptionalInput(
        map['annotateDefaultBranch'],
        pulumi.decodeString,
      ),
      branchNames: pulumi.decodeOptionalInput(
        map['branchNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
