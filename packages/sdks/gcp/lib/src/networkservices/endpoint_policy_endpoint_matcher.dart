// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_policy_endpoint_matcher_metadata_label_matcher.dart';

class const EndpointPolicyEndpointMatcher({
  /// The matcher is based on node metadata presented by xDS clients.
  /// Structure is documented below.
  required final pulumi.Input<EndpointPolicyEndpointMatcherMetadataLabelMatcher>
  metadataLabelMatcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataLabelMatcher':
          pulumi.Input.mapInputValue<
            EndpointPolicyEndpointMatcherMetadataLabelMatcher,
            Map<String, dynamic>
          >(metadataLabelMatcher, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataLabelMatcher: pulumi.decodeObjectInput(
        map['metadataLabelMatcher'],
        EndpointPolicyEndpointMatcherMetadataLabelMatcher.fromMap,
      ),
    );
  }
}
