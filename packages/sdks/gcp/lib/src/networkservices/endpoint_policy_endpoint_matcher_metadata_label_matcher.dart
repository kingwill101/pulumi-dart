// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_policy_endpoint_matcher_metadata_label_matcher_metadata_label.dart';

class const EndpointPolicyEndpointMatcherMetadataLabelMatcher({
  /// Specifies how matching should be done.
  /// Possible values are: `MATCH_ANY`, `MATCH_ALL`.
  required final pulumi.Input<String> metadataLabelMatchCriteria,

  /// The list of label value pairs that must match labels in the provided metadata based on filterMatchCriteria
  /// Structure is documented below.
  final pulumi.Input<
    List<EndpointPolicyEndpointMatcherMetadataLabelMatcherMetadataLabel>?
  >?
  metadataLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataLabelMatchCriteria': metadataLabelMatchCriteria,
      'metadataLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              EndpointPolicyEndpointMatcherMetadataLabelMatcherMetadataLabel
            >,
            List<Map<String, dynamic>>
          >(
            metadataLabels,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointPolicyEndpointMatcherMetadataLabelMatcherMetadataLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataLabelMatchCriteria: pulumi.decodeInput(
        map['metadataLabelMatchCriteria'],
        pulumi.decodeString,
      ),
      metadataLabels: pulumi.decodeOptionalInput(
        map['metadataLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointPolicyEndpointMatcherMetadataLabelMatcherMetadataLabel
              .fromMap,
        ),
      ),
    );
  }
}
