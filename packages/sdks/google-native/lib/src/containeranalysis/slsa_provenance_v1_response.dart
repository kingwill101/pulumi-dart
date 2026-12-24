// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_definition_response.dart';
import 'run_details_response.dart';

/// Keep in sync with schema at https://github.com/slsa-framework/slsa/blob/main/docs/provenance/schema/v1/provenance.proto Builder renamed to ProvenanceBuilder because of Java conflicts.
class const SlsaProvenanceV1Response({
  required final pulumi.Input<BuildDefinitionResponse> buildDefinition,
  required final pulumi.Input<RunDetailsResponse> runDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildDefinition':
          pulumi.Input.mapInputValue<
            BuildDefinitionResponse,
            Map<String, dynamic>
          >(buildDefinition, (value) => value.toMap()),
      'runDetails':
          pulumi.Input.mapInputValue<RunDetailsResponse, Map<String, dynamic>>(
            runDetails,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildDefinition: pulumi.decodeObjectInput(
        map['buildDefinition'],
        BuildDefinitionResponse.fromMap,
      ),
      runDetails: pulumi.decodeObjectInput(
        map['runDetails'],
        RunDetailsResponse.fromMap,
      ),
    );
  }
}
