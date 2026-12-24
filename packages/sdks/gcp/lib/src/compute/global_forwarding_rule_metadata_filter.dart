// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_forwarding_rule_metadata_filter_filter_label.dart';

class const GlobalForwardingRuleMetadataFilter({
  /// The list of label value pairs that must match labels in the
  /// provided metadata based on filterMatchCriteria
  /// This list must not be empty and can have at the most 64 entries.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GlobalForwardingRuleMetadataFilterFilterLabel>
  >
  filterLabels,

  /// Specifies how individual filterLabel matches within the list of
  /// filterLabels contribute towards the overall metadataFilter match.
  /// MATCH_ANY - At least one of the filterLabels must have a matching
  /// label in the provided metadata.
  /// MATCH_ALL - All filterLabels must have matching labels in the
  /// provided metadata.
  /// Possible values are: `MATCH_ANY`, `MATCH_ALL`.
  required final pulumi.Input<String> filterMatchCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterLabels':
          pulumi.Input.mapInputValue<
            List<GlobalForwardingRuleMetadataFilterFilterLabel>,
            List<Map<String, dynamic>>
          >(
            filterLabels,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalForwardingRuleMetadataFilterFilterLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filterMatchCriteria': filterMatchCriteria,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterLabels: pulumi.decodeInput(
        map['filterLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          GlobalForwardingRuleMetadataFilterFilterLabel.fromMap,
        ),
      ),
      filterMatchCriteria: pulumi.decodeInput(
        map['filterMatchCriteria'],
        pulumi.decodeString,
      ),
    );
  }
}
