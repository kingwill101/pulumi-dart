// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_custom_profile_entry_pattern.dart';

class const ZeroTrustDlpCustomProfileEntry({
  final pulumi.Input<String?>? description,
  required final pulumi.Input<bool> enabled,
  final pulumi.Input<String?>? entryId,
  required final pulumi.Input<String> name,
  required final pulumi.Input<ZeroTrustDlpCustomProfileEntryPattern> pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enabled': enabled,
      'entryId': ?entryId,
      'name': name,
      'pattern':
          pulumi.Input.mapInputValue<
            ZeroTrustDlpCustomProfileEntryPattern,
            Map<String, dynamic>
          >(pattern, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      entryId: pulumi.decodeOptionalInput(map['entryId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pattern: pulumi.decodeObjectInput(
        map['pattern'],
        ZeroTrustDlpCustomProfileEntryPattern.fromMap,
      ),
    );
  }
}
