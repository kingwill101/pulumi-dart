// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingBackendCodebase({
  /// The resource name for the Developer Connect
  /// [`gitRepositoryLink`](https://cloud.google.com/developer-connect/docs/api/reference/rest/v1/projects.locations.connections.gitRepositoryLinks)
  /// connected to this backend, in the format:
  /// projects/{project}/locations/{location}/connections/{connection}/gitRepositoryLinks/{repositoryLink}
  required final pulumi.Input<String> repository,

  /// If `repository` is provided, the directory relative to the root of the
  /// repository to use as the root for the deployed web app.
  final pulumi.Input<String?>? rootDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repository': repository,
      'rootDirectory': ?rootDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      rootDirectory: pulumi.decodeOptionalInput(
        map['rootDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
