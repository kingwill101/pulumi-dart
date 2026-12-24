// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ssh_keys_ssh_key.dart';

/// Result data returned by getSshKeys.
class const GetSshKeysResult({
  /// The ID of this resource.
  final String? id,
  final List<GetSshKeysSshKey>? sshKeys,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'sshKeys': ?switch (sshKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSshKeysSshKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sshKeys: pulumi.decodeOptional(
        map['sshKeys'],
        (value) => pulumi.decodeObjectList(value, GetSshKeysSshKey.fromMap),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
