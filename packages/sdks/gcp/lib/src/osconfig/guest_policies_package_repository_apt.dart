// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuestPoliciesPackageRepositoryApt({
  /// Type of archive files in this repository. The default behavior is DEB.
  /// Default value is `DEB`.
  /// Possible values are: `DEB`, `DEB_SRC`.
  final pulumi.Input<String?>? archiveType,

  /// List of components for this repository. Must contain at least one item.
  required final pulumi.Input<List<String>> components,

  /// Distribution of this repository.
  required final pulumi.Input<String> distribution,

  /// URI of the key file for this repository. The agent maintains a keyring at
  /// /etc/apt/trusted.gpg.d/osconfig_agent_managed.gpg containing all the keys in any applied guest policy.
  final pulumi.Input<String?>? gpgKey,

  /// URI for this repository.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveType': ?archiveType,
      'components': components,
      'distribution': distribution,
      'gpgKey': ?gpgKey,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveType: pulumi.decodeOptionalInput(
        map['archiveType'],
        pulumi.decodeString,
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
