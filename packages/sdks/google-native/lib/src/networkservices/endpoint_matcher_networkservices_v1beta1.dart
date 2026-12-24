// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_label_matcher.dart';

/// A definition of a matcher that selects endpoints to which the policies should be applied.
class const EndpointMatcherNetworkservicesV1beta1({
  /// The matcher is based on node metadata presented by xDS clients.
  final pulumi.Input<MetadataLabelMatcher?>? metadataLabelMatcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataLabelMatcher':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataLabelMatcher,
            Map<String, dynamic>
          >(metadataLabelMatcher, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataLabelMatcher: pulumi.decodeOptionalObjectInput(
        map['metadataLabelMatcher'],
        MetadataLabelMatcher.fromMap,
      ),
    );
  }
}
