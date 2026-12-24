// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_proximity_validator_referenced_by_entry.dart';

class const GetZeroTrustDlpProximityValidatorReferencedBy({
  /// The detection entries using this validator, ordered by name.
  required final pulumi.Input<
    List<GetZeroTrustDlpProximityValidatorReferencedByEntry>
  >
  entries,

  /// Number of detection entries this validator is attached to.
  required final pulumi.Input<int> entryCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDlpProximityValidatorReferencedByEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDlpProximityValidatorReferencedByEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entryCount': entryCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpProximityValidatorReferencedByEntry.fromMap,
        ),
      ),
      entryCount: pulumi.decodeInput(map['entryCount'], pulumi.decodeInt),
    );
  }
}
