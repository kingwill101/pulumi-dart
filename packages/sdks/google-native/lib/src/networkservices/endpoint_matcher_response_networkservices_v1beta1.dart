// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_label_matcher_response.dart';

/// A definition of a matcher that selects endpoints to which the policies should be applied.
class const EndpointMatcherResponseNetworkservicesV1beta1({
  /// The matcher is based on node metadata presented by xDS clients.
  required final pulumi.Input<MetadataLabelMatcherResponse>
  metadataLabelMatcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataLabelMatcher':
          pulumi.Input.mapInputValue<
            MetadataLabelMatcherResponse,
            Map<String, dynamic>
          >(metadataLabelMatcher, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataLabelMatcher: pulumi.decodeObjectInput(
        map['metadataLabelMatcher'],
        MetadataLabelMatcherResponse.fromMap,
      ),
    );
  }
}
