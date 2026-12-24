// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_definition_containeranalysis_v1alpha1.dart';
import 'run_details_containeranalysis_v1alpha1.dart';

/// Keep in sync with schema at https://github.com/slsa-framework/slsa/blob/main/docs/provenance/schema/v1/provenance.proto Builder renamed to ProvenanceBuilder because of Java conflicts.
class const SlsaProvenanceV1ContaineranalysisV1alpha1({
  final pulumi.Input<BuildDefinitionContaineranalysisV1alpha1?>?
  buildDefinition,
  final pulumi.Input<RunDetailsContaineranalysisV1alpha1?>? runDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            BuildDefinitionContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(buildDefinition, (value) => value.toMap()),
      'runDetails':
          ?pulumi.Input.mapOptionalInputValue<
            RunDetailsContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(runDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildDefinition: pulumi.decodeOptionalObjectInput(
        map['buildDefinition'],
        BuildDefinitionContaineranalysisV1alpha1.fromMap,
      ),
      runDetails: pulumi.decodeOptionalObjectInput(
        map['runDetails'],
        RunDetailsContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
