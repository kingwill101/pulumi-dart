// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomTargetTypeCustomActionsIncludeSkaffoldModuleGoogleCloudBuildRepo({
  /// Relative path from the repository root to the Skaffold file.
  final pulumi.Input<String?>? path,

  /// Branch or tag to use when cloning the repository.
  final pulumi.Input<String?>? ref,

  /// Cloud Build 2nd gen repository in the format of 'projects/&lt;project&gt;/locations/&lt;location&gt;/connections/&lt;connection&gt;/repositories/&lt;repository&gt;'.
  required final pulumi.Input<String> repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': ?path,
      'ref': ?ref,
      'repository': repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
    );
  }
}
