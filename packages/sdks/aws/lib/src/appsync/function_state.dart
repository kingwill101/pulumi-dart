// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_runtime.dart';
import 'function_sync_config.dart';

/// Input properties used for looking up and filtering Function resources.
class const FunctionState({
  /// ID of the associated AppSync API.
  final pulumi.Input<String?>? apiId,

  /// ARN of the Function object.
  final pulumi.Input<String?>? arn,

  /// Function code that contains the request and response functions. When code is used, the runtime is required. The runtime value must be APPSYNC_JS.
  final pulumi.Input<String?>? code,

  /// Function data source name.
  final pulumi.Input<String?>? dataSource,

  /// Function description.
  final pulumi.Input<String?>? description,

  /// Unique ID representing the Function object.
  final pulumi.Input<String?>? functionId,

  /// Version of the request mapping template. Currently the supported value is `2018-05-29`. Does not apply when specifying `code`.
  final pulumi.Input<String?>? functionVersion,

  /// Maximum batching size for a resolver. Valid values are between `0` and `2000`.
  final pulumi.Input<int?>? maxBatchSize,

  /// Function name. The function name does not have to be unique.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Function request mapping template. Functions support only the 2018-05-29 version of the request mapping template.
  final pulumi.Input<String?>? requestMappingTemplate,

  /// Function response mapping template.
  final pulumi.Input<String?>? responseMappingTemplate,

  /// Runtime used by an AWS AppSync pipeline resolver or AWS AppSync function. Specifies the name and version of the runtime to use. Note that if a runtime is specified, code must also be specified. See `runtime` Block for details.
  final pulumi.Input<FunctionRuntime?>? runtime,

  /// Sync configuration for a resolver. See `syncConfig` Block for details.
  final pulumi.Input<FunctionSyncConfig?>? syncConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'arn': ?arn,
      'code': ?code,
      'dataSource': ?dataSource,
      'description': ?description,
      'functionId': ?functionId,
      'functionVersion': ?functionVersion,
      'maxBatchSize': ?maxBatchSize,
      'name': ?name,
      'region': ?region,
      'requestMappingTemplate': ?requestMappingTemplate,
      'responseMappingTemplate': ?responseMappingTemplate,
      'runtime':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionRuntime,
            Map<String, dynamic>
          >(runtime, (value) => value.toMap()),
      'syncConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionSyncConfig,
            Map<String, dynamic>
          >(syncConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functionId: pulumi.decodeOptionalInput(
        map['functionId'],
        pulumi.decodeString,
      ),
      functionVersion: pulumi.decodeOptionalInput(
        map['functionVersion'],
        pulumi.decodeString,
      ),
      maxBatchSize: pulumi.decodeOptionalInput(
        map['maxBatchSize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestMappingTemplate: pulumi.decodeOptionalInput(
        map['requestMappingTemplate'],
        pulumi.decodeString,
      ),
      responseMappingTemplate: pulumi.decodeOptionalInput(
        map['responseMappingTemplate'],
        pulumi.decodeString,
      ),
      runtime: pulumi.decodeOptionalObjectInput(
        map['runtime'],
        FunctionRuntime.fromMap,
      ),
      syncConfig: pulumi.decodeOptionalObjectInput(
        map['syncConfig'],
        FunctionSyncConfig.fromMap,
      ),
    );
  }
}
