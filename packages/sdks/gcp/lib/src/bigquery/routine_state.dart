// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routine_argument.dart';
import 'routine_external_runtime_options.dart';
import 'routine_python_options.dart';
import 'routine_remote_function_options.dart';
import 'routine_spark_options.dart';

/// Input properties used for looking up and filtering Routine resources.
class const RoutineState({
  /// Input/output argument of a function or a stored procedure.
  /// Structure is documented below.
  final pulumi.Input<List<RoutineArgument>?>? arguments,

  /// The time when this routine was created, in milliseconds since the
  /// epoch.
  final pulumi.Input<int?>? creationTime,

  /// If set to DATA_MASKING, the function is validated and made available as a masking function. For more information, see https://cloud.google.com/bigquery/docs/user-defined-functions#custom-mask
  /// Possible values are: `DATA_MASKING`.
  final pulumi.Input<String?>? dataGovernanceType,

  /// The ID of the dataset containing this routine
  final pulumi.Input<String?>? datasetId,

  /// The body of the routine. For functions, this is the expression in the AS clause.
  /// If language=SQL, it is the substring inside (but excluding) the parentheses.
  final pulumi.Input<String?>? definitionBody,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the routine if defined.
  final pulumi.Input<String?>? description,

  /// The determinism level of the JavaScript UDF if defined.
  /// Possible values are: `DETERMINISM_LEVEL_UNSPECIFIED`, `DETERMINISTIC`, `NOT_DETERMINISTIC`.
  final pulumi.Input<String?>? determinismLevel,

  /// (Optional, Beta)
  /// Options for the runtime of the external system.
  /// This field is only applicable for Python UDFs.
  /// Structure is documented below.
  final pulumi.Input<RoutineExternalRuntimeOptions?>? externalRuntimeOptions,

  /// Optional. If language = "JAVASCRIPT", this field stores the path of the
  /// imported JAVASCRIPT libraries.
  final pulumi.Input<List<String>?>? importedLibraries,

  /// The language of the routine.
  /// Possible values are: `SQL`, `JAVASCRIPT`, `PYTHON`, `JAVA`, `SCALA`.
  final pulumi.Input<String?>? language,

  /// The time when this routine was modified, in milliseconds since the
  /// epoch.
  final pulumi.Input<int?>? lastModifiedTime,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// (Optional, Beta)
  /// Options for a user-defined Python function.
  /// Structure is documented below.
  final pulumi.Input<RoutinePythonOptions?>? pythonOptions,

  /// Remote function specific options.
  /// Structure is documented below.
  final pulumi.Input<RoutineRemoteFunctionOptions?>? remoteFunctionOptions,

  /// Optional. Can be set only if routineType = "TABLE_VALUED_FUNCTION".
  /// If absent, the return table type is inferred from definitionBody at query time in each query
  /// that references this routine. If present, then the columns in the evaluated table result will
  /// be cast to match the column types specificed in return table type, at query time.
  final pulumi.Input<String?>? returnTableType,

  /// A JSON schema for the return type. Optional if language = "SQL"; required otherwise.
  /// If absent, the return type is inferred from definitionBody at query time in each query
  /// that references this routine. If present, then the evaluated result will be cast to
  /// the specified returned type at query time. ~&gt;**NOTE**: Because this field expects a JSON
  /// string, any changes to the string will create a diff, even if the JSON itself hasn't
  /// changed. If the API returns a different value for the same schema, e.g. it switche
  /// d the order of values or replaced STRUCT field type with RECORD field type, we currently
  /// cannot suppress the recurring diff this causes. As a workaround, we recommend using
  /// the schema as returned by the API.
  final pulumi.Input<String?>? returnType,

  /// The ID of the the routine. The ID must contain only letters (a-z, A-Z), numbers (0-9), or underscores (_). The maximum length is 256 characters.
  final pulumi.Input<String?>? routineId,

  /// The type of routine.
  /// Possible values are: `SCALAR_FUNCTION`, `PROCEDURE`, `TABLE_VALUED_FUNCTION`.
  final pulumi.Input<String?>? routineType,

  /// Optional. The security mode of the routine, if defined. If not defined, the security mode is automatically determined from the routine's configuration.
  /// Possible values are: `DEFINER`, `INVOKER`.
  final pulumi.Input<String?>? securityMode,

  /// Optional. If language is one of "PYTHON", "JAVA", "SCALA", this field stores the options for spark stored procedure.
  /// Structure is documented below.
  final pulumi.Input<RoutineSparkOptions?>? sparkOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutineArgument>,
            List<Map<String, dynamic>>
          >(
            arguments,
            (value) =>
                pulumi.Input.encodeList<RoutineArgument, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'creationTime': ?creationTime,
      'dataGovernanceType': ?dataGovernanceType,
      'datasetId': ?datasetId,
      'definitionBody': ?definitionBody,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'determinismLevel': ?determinismLevel,
      'externalRuntimeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            RoutineExternalRuntimeOptions,
            Map<String, dynamic>
          >(externalRuntimeOptions, (value) => value.toMap()),
      'importedLibraries': ?importedLibraries,
      'language': ?language,
      'lastModifiedTime': ?lastModifiedTime,
      'project': ?project,
      'pythonOptions':
          ?pulumi.Input.mapOptionalInputValue<
            RoutinePythonOptions,
            Map<String, dynamic>
          >(pythonOptions, (value) => value.toMap()),
      'remoteFunctionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            RoutineRemoteFunctionOptions,
            Map<String, dynamic>
          >(remoteFunctionOptions, (value) => value.toMap()),
      'returnTableType': ?returnTableType,
      'returnType': ?returnType,
      'routineId': ?routineId,
      'routineType': ?routineType,
      'securityMode': ?securityMode,
      'sparkOptions':
          ?pulumi.Input.mapOptionalInputValue<
            RoutineSparkOptions,
            Map<String, dynamic>
          >(sparkOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeObjectList(value, RoutineArgument.fromMap),
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeInt,
      ),
      dataGovernanceType: pulumi.decodeOptionalInput(
        map['dataGovernanceType'],
        pulumi.decodeString,
      ),
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
        pulumi.decodeString,
      ),
      definitionBody: pulumi.decodeOptionalInput(
        map['definitionBody'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      determinismLevel: pulumi.decodeOptionalInput(
        map['determinismLevel'],
        pulumi.decodeString,
      ),
      externalRuntimeOptions: pulumi.decodeOptionalObjectInput(
        map['externalRuntimeOptions'],
        RoutineExternalRuntimeOptions.fromMap,
      ),
      importedLibraries: pulumi.decodeOptionalInput(
        map['importedLibraries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pythonOptions: pulumi.decodeOptionalObjectInput(
        map['pythonOptions'],
        RoutinePythonOptions.fromMap,
      ),
      remoteFunctionOptions: pulumi.decodeOptionalObjectInput(
        map['remoteFunctionOptions'],
        RoutineRemoteFunctionOptions.fromMap,
      ),
      returnTableType: pulumi.decodeOptionalInput(
        map['returnTableType'],
        pulumi.decodeString,
      ),
      returnType: pulumi.decodeOptionalInput(
        map['returnType'],
        pulumi.decodeString,
      ),
      routineId: pulumi.decodeOptionalInput(
        map['routineId'],
        pulumi.decodeString,
      ),
      routineType: pulumi.decodeOptionalInput(
        map['routineType'],
        pulumi.decodeString,
      ),
      securityMode: pulumi.decodeOptionalInput(
        map['securityMode'],
        pulumi.decodeString,
      ),
      sparkOptions: pulumi.decodeOptionalObjectInput(
        map['sparkOptions'],
        RoutineSparkOptions.fromMap,
      ),
    );
  }
}
