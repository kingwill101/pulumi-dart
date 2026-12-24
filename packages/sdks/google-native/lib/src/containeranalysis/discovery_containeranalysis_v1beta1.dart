// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovery_analysis_kind_containeranalysis_v1beta1.dart';

/// A note that indicates a type of analysis a provider would perform. This note exists in a provider's project. A `Discovery` occurrence is created in a consumer's project at the start of analysis.
class const DiscoveryContaineranalysisV1beta1({
  /// Immutable. The kind of analysis that is handled by this discovery.
  required final pulumi.Input<DiscoveryAnalysisKindContaineranalysisV1beta1>
  analysisKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisKind':
          pulumi.Input.mapInputValue<
            DiscoveryAnalysisKindContaineranalysisV1beta1,
            String
          >(analysisKind, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisKind: pulumi.decodeEnumInput(
        map['analysisKind'],
        DiscoveryAnalysisKindContaineranalysisV1beta1.fromValue,
      ),
    );
  }
}
