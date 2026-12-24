// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceRepositoryZypper({
  /// Required. The location of the repository directory.
  required final pulumi.Input<String> baseUrl,

  /// The display name of the repository.
  final pulumi.Input<String?>? displayName,

  /// URIs of GPG keys.
  final pulumi.Input<List<String>?>? gpgKeys,

  /// Required. A one word, unique name for this repository. This is the `repo
  /// id` in the zypper config file and also the `displayName` if
  /// `displayName` is omitted. This id is also used as the unique
  /// identifier when checking for GuestPolicy conflicts.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUrl': baseUrl,
      'displayName': ?displayName,
      'gpgKeys': ?gpgKeys,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseUrl: pulumi.decodeInput(map['baseUrl'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gpgKeys: pulumi.decodeOptionalInput(
        map['gpgKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
