// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a single Apt package repository. This repository is added to a repo file that is stored at `/etc/apt/sources.list.d/google_osconfig.list`.
class const AptRepositoryResponse({
  /// Type of archive files in this repository. The default behavior is DEB.
  required final pulumi.Input<String> archiveType,

  /// List of components for this repository. Must contain at least one item.
  required final pulumi.Input<List<String>> components,

  /// Distribution of this repository.
  required final pulumi.Input<String> distribution,

  /// URI of the key file for this repository. The agent maintains a keyring at `/etc/apt/trusted.gpg.d/osconfig_agent_managed.gpg` containing all the keys in any applied guest policy.
  required final pulumi.Input<String> gpgKey,

  /// URI for this repository.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveType': archiveType,
      'components': components,
      'distribution': distribution,
      'gpgKey': gpgKey,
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
      gpgKey: pulumi.decodeInput(map['gpgKey'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
