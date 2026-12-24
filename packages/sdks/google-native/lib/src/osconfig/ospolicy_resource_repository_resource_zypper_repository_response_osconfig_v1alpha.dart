// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a single zypper package repository. These are added to a repo file that is managed at `/etc/zypp/repos.d/google_osconfig.repo`.
class const OSPolicyResourceRepositoryResourceZypperRepositoryResponseOsconfigV1alpha({
  /// The location of the repository directory.
  required final pulumi.Input<String> baseUrl,

  /// The display name of the repository.
  required final pulumi.Input<String> displayName,

  /// URIs of GPG keys.
  required final pulumi.Input<List<String>> gpgKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUrl': baseUrl,
      'displayName': displayName,
      'gpgKeys': gpgKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseUrl: pulumi.decodeInput(map['baseUrl'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      gpgKeys: pulumi.decodeInput(
        map['gpgKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
