// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_repository_resource_apt_repository_archive_type_osconfig_v1alpha.dart';

/// Represents a single apt package repository. These will be added to a repo file that will be managed at `/etc/apt/sources.list.d/google_osconfig.list`.
class const OSPolicyResourceRepositoryResourceAptRepositoryOsconfigV1alpha({
  /// Type of archive files in this repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceAptRepositoryArchiveTypeOsconfigV1alpha
  >
  archiveType,

  /// List of components for this repository. Must contain at least one item.
  required final pulumi.Input<List<String>> components,

  /// Distribution of this repository.
  required final pulumi.Input<String> distribution,

  /// URI of the key file for this repository. The agent maintains a keyring at `/etc/apt/trusted.gpg.d/osconfig_agent_managed.gpg`.
  final pulumi.Input<String?>? gpgKey,

  /// URI for this repository.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveType':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceAptRepositoryArchiveTypeOsconfigV1alpha,
            String
          >(archiveType, (value) => value.wireValue),
      'components': components,
      'distribution': distribution,
      'gpgKey': ?gpgKey,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveType: pulumi.decodeEnumInput(
        map['archiveType'],
        OSPolicyResourceRepositoryResourceAptRepositoryArchiveTypeOsconfigV1alpha
            .fromValue,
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
