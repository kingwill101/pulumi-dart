// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_definition.dart';
import 'run_details.dart';

/// Keep in sync with schema at https://github.com/slsa-framework/slsa/blob/main/docs/provenance/schema/v1/provenance.proto Builder renamed to ProvenanceBuilder because of Java conflicts.
class const SlsaProvenanceV1({
  final pulumi.Input<BuildDefinition?>? buildDefinition,
  final pulumi.Input<RunDetails?>? runDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            BuildDefinition,
            Map<String, dynamic>
          >(buildDefinition, (value) => value.toMap()),
      'runDetails':
          ?pulumi.Input.mapOptionalInputValue<RunDetails, Map<String, dynamic>>(
            runDetails,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildDefinition: pulumi.decodeOptionalObjectInput(
        map['buildDefinition'],
        BuildDefinition.fromMap,
      ),
      runDetails: pulumi.decodeOptionalObjectInput(
        map['runDetails'],
        RunDetails.fromMap,
      ),
    );
  }
}
