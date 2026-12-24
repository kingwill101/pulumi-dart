// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_custom_entry_pattern.dart';

/// {@template pulumi_index_zero_trust_dlp_custom_entry_zero_trust_dlp_custom_entry_args_doc}
/// The set of arguments for ZeroTrustDlpCustomEntry.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_custom_entry_zero_trust_dlp_custom_entry_args_doc}
class const ZeroTrustDlpCustomEntryArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? description,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> name,
  required final pulumi.Input<ZeroTrustDlpCustomEntryPattern> pattern,
  final pulumi.Input<String?>? profileId,

  /// Validators the new entry should reference, by id, at most 10.
  final pulumi.Input<List<String>?>? validatorIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'enabled': enabled,
      'name': name,
      'pattern':
          pulumi.Input.mapInputValue<
            ZeroTrustDlpCustomEntryPattern,
            Map<String, dynamic>
          >(pattern, (value) => value.toMap()),
      'profileId': ?profileId,
      'validatorIds': ?validatorIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pattern: pulumi.decodeObjectInput(
        map['pattern'],
        ZeroTrustDlpCustomEntryPattern.fromMap,
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      validatorIds: pulumi.decodeOptionalInput(
        map['validatorIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
