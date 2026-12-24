// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Location of the source in a 2nd-gen Google Cloud Build repository resource.
class const ConnectedRepositoryResponse({
  /// Directory, relative to the source root, in which to run the build.
  required final pulumi.Input<String> dir,

  /// Name of the Google Cloud Build repository, formatted as `projects/*/locations/*/connections/*/repositories/*`.
  required final pulumi.Input<String> repository,

  /// The revision to fetch from the Git repository such as a branch, a tag, a commit SHA, or any Git ref.
  required final pulumi.Input<String> revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dir': dir,
      'repository': repository,
      'revision': revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dir: pulumi.decodeInput(map['dir'], pulumi.decodeString),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
    );
  }
}
