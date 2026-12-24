// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_big_query_routine_spec.dart';
import 'google_cloud_datacatalog_v1_routine_spec_argument.dart';
import 'google_cloud_datacatalog_v1_routine_spec_routine_type.dart';

/// Specification that applies to a routine. Valid only for entries with the `ROUTINE` type.
class const GoogleCloudDatacatalogV1RoutineSpec({
  /// Fields specific for BigQuery routines.
  final pulumi.Input<GoogleCloudDatacatalogV1BigQueryRoutineSpec?>?
  bigqueryRoutineSpec,

  /// The body of the routine.
  final pulumi.Input<String?>? definitionBody,

  /// The language the routine is written in. The exact value depends on the source system. For BigQuery routines, possible values are: * `SQL` * `JAVASCRIPT`
  final pulumi.Input<String?>? language,

  /// Return type of the argument. The exact value depends on the source system and the language.
  final pulumi.Input<String?>? returnType,

  /// Arguments of the routine.
  final pulumi.Input<List<GoogleCloudDatacatalogV1RoutineSpecArgument>?>?
  routineArguments,

  /// The type of the routine.
  final pulumi.Input<GoogleCloudDatacatalogV1RoutineSpecRoutineType?>?
  routineType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryRoutineSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1BigQueryRoutineSpec,
            Map<String, dynamic>
          >(bigqueryRoutineSpec, (value) => value.toMap()),
      'definitionBody': ?definitionBody,
      'language': ?language,
      'returnType': ?returnType,
      'routineArguments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDatacatalogV1RoutineSpecArgument>,
            List<Map<String, dynamic>>
          >(
            routineArguments,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1RoutineSpecArgument,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routineType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1RoutineSpecRoutineType,
            String
          >(routineType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryRoutineSpec: pulumi.decodeOptionalObjectInput(
        map['bigqueryRoutineSpec'],
        GoogleCloudDatacatalogV1BigQueryRoutineSpec.fromMap,
      ),
      definitionBody: pulumi.decodeOptionalInput(
        map['definitionBody'],
        pulumi.decodeString,
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      returnType: pulumi.decodeOptionalInput(
        map['returnType'],
        pulumi.decodeString,
      ),
      routineArguments: pulumi.decodeOptionalInput(
        map['routineArguments'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1RoutineSpecArgument.fromMap,
        ),
      ),
      routineType: pulumi.decodeEnumOptionalInput(
        map['routineType'],
        GoogleCloudDatacatalogV1RoutineSpecRoutineType.fromValue,
      ),
    );
  }
}
