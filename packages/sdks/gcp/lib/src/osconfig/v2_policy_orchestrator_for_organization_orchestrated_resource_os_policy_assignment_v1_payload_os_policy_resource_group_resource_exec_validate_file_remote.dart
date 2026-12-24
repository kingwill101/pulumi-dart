// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFileRemote({
  /// SHA256 checksum of the remote file.
  final pulumi.Input<String?>? sha256Checksum,

  /// Required. URI from which to fetch the object. It should contain both the
  /// protocol and path following the format `{protocol}://{location}`.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sha256Checksum': ?sha256Checksum, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sha256Checksum: pulumi.decodeOptionalInput(
        map['sha256Checksum'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
