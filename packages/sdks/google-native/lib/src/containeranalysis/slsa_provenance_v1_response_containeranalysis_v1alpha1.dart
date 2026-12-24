// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_definition_response_containeranalysis_v1alpha1.dart';
import 'run_details_response_containeranalysis_v1alpha1.dart';

/// Keep in sync with schema at https://github.com/slsa-framework/slsa/blob/main/docs/provenance/schema/v1/provenance.proto Builder renamed to ProvenanceBuilder because of Java conflicts.
class const SlsaProvenanceV1ResponseContaineranalysisV1alpha1({
  required final pulumi.Input<BuildDefinitionResponseContaineranalysisV1alpha1>
  buildDefinition,
  required final pulumi.Input<RunDetailsResponseContaineranalysisV1alpha1>
  runDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildDefinition':
          pulumi.Input.mapInputValue<
            BuildDefinitionResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(buildDefinition, (value) => value.toMap()),
      'runDetails':
          pulumi.Input.mapInputValue<
            RunDetailsResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(runDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildDefinition: pulumi.decodeObjectInput(
        map['buildDefinition'],
        BuildDefinitionResponseContaineranalysisV1alpha1.fromMap,
      ),
      runDetails: pulumi.decodeObjectInput(
        map['runDetails'],
        RunDetailsResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
