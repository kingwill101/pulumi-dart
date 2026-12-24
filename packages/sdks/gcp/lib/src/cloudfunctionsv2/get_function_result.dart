// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_build_config.dart';
import 'get_function_event_trigger.dart';
import 'get_function_service_config.dart';

/// Result data returned by getFunction.
class const GetFunctionResult({
  final List<GetFunctionBuildConfig>? buildConfigs,
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final String? environment,
  final List<GetFunctionEventTrigger>? eventTriggers,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kmsKeyName,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetFunctionServiceConfig>? serviceConfigs,
  final String? state,
  final String? updateTime,
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildConfigs': ?switch (buildConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFunctionBuildConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'environment': ?environment,
      'eventTriggers': ?switch (eventTriggers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionEventTrigger,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'serviceConfigs': ?switch (serviceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionServiceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'updateTime': ?updateTime,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildConfigs: pulumi.decodeOptional(
        map['buildConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionBuildConfig.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      eventTriggers: pulumi.decodeOptional(
        map['eventTriggers'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionEventTrigger.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceConfigs: pulumi.decodeOptional(
        map['serviceConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionServiceConfig.fromMap),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
