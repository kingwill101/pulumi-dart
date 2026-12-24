// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_proximity_validator_referenced_by_entry.dart';

class const ZeroTrustDlpProximityValidatorReferencedBy({
  /// The detection entries using this validator, ordered by name.
  final pulumi.Input<List<ZeroTrustDlpProximityValidatorReferencedByEntry>?>?
  entries,

  /// Number of detection entries this validator is attached to.
  final pulumi.Input<int?>? entryCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpProximityValidatorReferencedByEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpProximityValidatorReferencedByEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entryCount': ?entryCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpProximityValidatorReferencedByEntry.fromMap,
        ),
      ),
      entryCount: pulumi.decodeOptionalInput(
        map['entryCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
