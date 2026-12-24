// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ssh_keys_filter.dart';
import 'get_ssh_keys_sort.dart';
import 'get_ssh_keys_ssh_key.dart';

/// Result data returned by getSshKeys.
class const GetSshKeysResult({
  final List<GetSshKeysFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetSshKeysSort>? sorts,

  /// A list of SSH Keys. Each SSH Key has the following attributes:
  final List<GetSshKeysSshKey>? sshKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSshKeysFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSshKeysSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sshKeys': ?switch (sshKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSshKeysSshKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSshKeysFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetSshKeysSort.fromMap),
      ),
      sshKeys: pulumi.decodeOptional(
        map['sshKeys'],
        (value) => pulumi.decodeObjectList(value, GetSshKeysSshKey.fromMap),
      ),
    );
  }
}
