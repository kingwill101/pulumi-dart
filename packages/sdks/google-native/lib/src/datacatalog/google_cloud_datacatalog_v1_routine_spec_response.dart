// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_big_query_routine_spec_response.dart';
import 'google_cloud_datacatalog_v1_routine_spec_argument_response.dart';

/// Specification that applies to a routine. Valid only for entries with the `ROUTINE` type.
class const GoogleCloudDatacatalogV1RoutineSpecResponse({
  /// Fields specific for BigQuery routines.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1BigQueryRoutineSpecResponse
  >
  bigqueryRoutineSpec,

  /// The body of the routine.
  required final pulumi.Input<String> definitionBody,

  /// The language the routine is written in. The exact value depends on the source system. For BigQuery routines, possible values are: * `SQL` * `JAVASCRIPT`
  required final pulumi.Input<String> language,

  /// Return type of the argument. The exact value depends on the source system and the language.
  required final pulumi.Input<String> returnType,

  /// Arguments of the routine.
  required final pulumi.Input<
    List<GoogleCloudDatacatalogV1RoutineSpecArgumentResponse>
  >
  routineArguments,

  /// The type of the routine.
  required final pulumi.Input<String> routineType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryRoutineSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1BigQueryRoutineSpecResponse,
            Map<String, dynamic>
          >(bigqueryRoutineSpec, (value) => value.toMap()),
      'definitionBody': definitionBody,
      'language': language,
      'returnType': returnType,
      'routineArguments':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDatacatalogV1RoutineSpecArgumentResponse>,
            List<Map<String, dynamic>>
          >(
            routineArguments,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1RoutineSpecArgumentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routineType': routineType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryRoutineSpec: pulumi.decodeObjectInput(
        map['bigqueryRoutineSpec'],
        GoogleCloudDatacatalogV1BigQueryRoutineSpecResponse.fromMap,
      ),
      definitionBody: pulumi.decodeInput(
        map['definitionBody'],
        pulumi.decodeString,
      ),
      language: pulumi.decodeInput(map['language'], pulumi.decodeString),
      returnType: pulumi.decodeInput(map['returnType'], pulumi.decodeString),
      routineArguments: pulumi.decodeInput(
        map['routineArguments'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1RoutineSpecArgumentResponse.fromMap,
        ),
      ),
      routineType: pulumi.decodeInput(map['routineType'], pulumi.decodeString),
    );
  }
}
