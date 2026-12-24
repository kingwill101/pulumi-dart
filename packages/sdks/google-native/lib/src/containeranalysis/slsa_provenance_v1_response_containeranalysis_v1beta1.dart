// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_definition_response_containeranalysis_v1beta1.dart';
import 'run_details_response_containeranalysis_v1beta1.dart';

/// Keep in sync with schema at https://github.com/slsa-framework/slsa/blob/main/docs/provenance/schema/v1/provenance.proto Builder renamed to ProvenanceBuilder because of Java conflicts.
class const SlsaProvenanceV1ResponseContaineranalysisV1beta1({
  required final pulumi.Input<BuildDefinitionResponseContaineranalysisV1beta1>
  buildDefinition,
  required final pulumi.Input<RunDetailsResponseContaineranalysisV1beta1>
  runDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildDefinition':
          pulumi.Input.mapInputValue<
            BuildDefinitionResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(buildDefinition, (value) => value.toMap()),
      'runDetails':
          pulumi.Input.mapInputValue<
            RunDetailsResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(runDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildDefinition: pulumi.decodeObjectInput(
        map['buildDefinition'],
        BuildDefinitionResponseContaineranalysisV1beta1.fromMap,
      ),
      runDetails: pulumi.decodeObjectInput(
        map['runDetails'],
        RunDetailsResponseContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
