// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceRepositoryApt({
  /// Required. Type of archive files in this repository.
  /// Possible values:
  /// ARCHIVE_TYPE_UNSPECIFIED
  /// DEB
  /// DEB_SRC
  required final pulumi.Input<String> archiveType,

  /// Required. List of components for this repository. Must contain at least one
  /// item.
  required final pulumi.Input<List<String>> components,

  /// Required. Distribution of this repository.
  required final pulumi.Input<String> distribution,

  /// URI of the key file for this repository. The agent maintains a
  /// keyring at `/etc/apt/trusted.gpg.d/osconfig_agent_managed.gpg`.
  final pulumi.Input<String?>? gpgKey,

  /// Required. URI for this repository.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveType': archiveType,
      'components': components,
      'distribution': distribution,
      'gpgKey': ?gpgKey,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveType: pulumi.decodeInput(map['archiveType'], pulumi.decodeString),
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      distribution: pulumi.decodeInput(
        map['distribution'],
        pulumi.decodeString,
      ),
      gpgKey: pulumi.decodeOptionalInput(map['gpgKey'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
