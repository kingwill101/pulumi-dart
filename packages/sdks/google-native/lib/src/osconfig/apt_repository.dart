// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apt_repository_archive_type.dart';

/// Represents a single Apt package repository. This repository is added to a repo file that is stored at `/etc/apt/sources.list.d/google_osconfig.list`.
class const AptRepository({
  /// Type of archive files in this repository. The default behavior is DEB.
  final pulumi.Input<AptRepositoryArchiveType?>? archiveType,

  /// List of components for this repository. Must contain at least one item.
  required final pulumi.Input<List<String>> components,

  /// Distribution of this repository.
  required final pulumi.Input<String> distribution,

  /// URI of the key file for this repository. The agent maintains a keyring at `/etc/apt/trusted.gpg.d/osconfig_agent_managed.gpg` containing all the keys in any applied guest policy.
  final pulumi.Input<String?>? gpgKey,

  /// URI for this repository.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveType':
          ?pulumi.Input.mapOptionalInputValue<AptRepositoryArchiveType, String>(
            archiveType,
            (value) => value.wireValue,
          ),
      'components': components,
      'distribution': distribution,
      'gpgKey': ?gpgKey,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveType: pulumi.decodeEnumOptionalInput(
        map['archiveType'],
        AptRepositoryArchiveType.fromValue,
      ),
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
