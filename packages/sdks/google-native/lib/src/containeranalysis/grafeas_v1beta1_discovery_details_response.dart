// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovered_response_containeranalysis_v1beta1.dart';

/// Details of a discovery occurrence.
class const GrafeasV1beta1DiscoveryDetailsResponse({
  /// Analysis status for the discovered resource.
  required final pulumi.Input<DiscoveredResponseContaineranalysisV1beta1>
  discovered,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discovered':
          pulumi.Input.mapInputValue<
            DiscoveredResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(discovered, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discovered: pulumi.decodeObjectInput(
        map['discovered'],
        DiscoveredResponseContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
