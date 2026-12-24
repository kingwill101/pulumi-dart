// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_matching_auto_merging_conflict_resolution.dart';
import 'domain_matching_auto_merging_consolidation.dart';

class const DomainMatchingAutoMerging({
  /// A block that specifies how the auto-merging process should resolve conflicts between different profiles. Documented below.
  final pulumi.Input<DomainMatchingAutoMergingConflictResolution?>?
  conflictResolution,

  /// A block that specifies a list of matching attributes that represent matching criteria. If two profiles meet at least one of the requirements in the matching attributes list, they will be merged. Documented below.
  /// * `minAllowedConfidenceScoreForMerging ` - (Optional) A number between 0 and 1 that represents the minimum confidence score required for profiles within a matching group to be merged during the auto-merge process. A higher score means higher similarity required to merge profiles.
  final pulumi.Input<DomainMatchingAutoMergingConsolidation?>? consolidation,

  /// The flag that enables the auto-merging of duplicate profiles.
  required final pulumi.Input<bool> enabled,
  final pulumi.Input<double?>? minAllowedConfidenceScoreForMerging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conflictResolution':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMatchingAutoMergingConflictResolution,
            Map<String, dynamic>
          >(conflictResolution, (value) => value.toMap()),
      'consolidation':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMatchingAutoMergingConsolidation,
            Map<String, dynamic>
          >(consolidation, (value) => value.toMap()),
      'enabled': enabled,
      'minAllowedConfidenceScoreForMerging':
          ?minAllowedConfidenceScoreForMerging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conflictResolution: pulumi.decodeOptionalObjectInput(
        map['conflictResolution'],
        DomainMatchingAutoMergingConflictResolution.fromMap,
      ),
      consolidation: pulumi.decodeOptionalObjectInput(
        map['consolidation'],
        DomainMatchingAutoMergingConsolidation.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      minAllowedConfidenceScoreForMerging: pulumi.decodeOptionalInput(
        map['minAllowedConfidenceScoreForMerging'],
        pulumi.decodeNumber,
      ),
    );
  }
}
