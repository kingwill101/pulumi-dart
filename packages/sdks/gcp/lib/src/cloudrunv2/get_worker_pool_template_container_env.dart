// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_template_container_env_value_source.dart';

class const GetWorkerPoolTemplateContainerEnv({
  /// The name of the Cloud Run v2 Worker Pool.
  required final pulumi.Input<String> name,

  /// Literal value of the environment variable. Defaults to "" and the maximum allowed length is 32768 characters. Variable references are not supported in Cloud Run.
  required final pulumi.Input<String> value,

  /// Source for the environment variable's value.
  required final pulumi.Input<
    List<GetWorkerPoolTemplateContainerEnvValueSource>
  >
  valueSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'value': value,
      'valueSources':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerEnvValueSource>,
            List<Map<String, dynamic>>
          >(
            valueSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerEnvValueSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      valueSources: pulumi.decodeInput(
        map['valueSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerEnvValueSource.fromMap,
        ),
      ),
    );
  }
}
