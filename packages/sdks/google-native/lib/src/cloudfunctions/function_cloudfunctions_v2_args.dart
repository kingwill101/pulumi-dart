// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_config.dart';
import 'event_trigger_cloudfunctions_v2.dart';
import 'function_environment.dart';
import 'service_config.dart';

/// {@template pulumi_cloudfunctions_v2_function_cloudfunctions_v2_args_doc}
/// The set of arguments for Function.
/// {@endtemplate}
/// {@macro pulumi_cloudfunctions_v2_function_cloudfunctions_v2_args_doc}
class const FunctionCloudfunctionsV2Args({
  /// Describes the Build step of the function that builds a container from the given source.
  final pulumi.Input<BuildConfig?>? buildConfig,

  /// User-provided description of a function.
  final pulumi.Input<String?>? description,

  /// Describe whether the function is 1st Gen or 2nd Gen.
  final pulumi.Input<FunctionEnvironment?>? environment,

  /// An Eventarc trigger managed by Google Cloud Functions that fires events in response to a condition in another service.
  final pulumi.Input<EventTriggerCloudfunctionsV2?>? eventTrigger,

  /// The ID to use for the function, which will become the final component of the function's resource name. This value should be 4-63 characters, and valid characters are /a-z-/.
  final pulumi.Input<String?>? functionId,

  /// [Preview] Resource name of a KMS crypto key (managed by the user) used to encrypt/decrypt function resources. It must match the pattern `projects/{project}/locations/{location}/keyRings/{key_ring}/cryptoKeys/{crypto_key}`.
  final pulumi.Input<String?>? kmsKeyName,

  /// Labels associated with this Cloud Function.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// A user-defined name of the function. Function names must be unique globally and match pattern `projects/*/locations/*/functions/*`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Describes the Service being deployed. Currently deploys services to Cloud Run (fully managed).
  final pulumi.Input<ServiceConfig?>? serviceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'description': ?description,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<FunctionEnvironment, String>(
            environment,
            (value) => value.wireValue,
          ),
      'eventTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            EventTriggerCloudfunctionsV2,
            Map<String, dynamic>
          >(eventTrigger, (value) => value.toMap()),
      'functionId': ?functionId,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'serviceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceConfig,
            Map<String, dynamic>
          >(serviceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildConfig: pulumi.decodeOptionalObjectInput(
        map['buildConfig'],
        BuildConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeEnumOptionalInput(
        map['environment'],
        FunctionEnvironment.fromValue,
      ),
      eventTrigger: pulumi.decodeOptionalObjectInput(
        map['eventTrigger'],
        EventTriggerCloudfunctionsV2.fromMap,
      ),
      functionId: pulumi.decodeOptionalInput(
        map['functionId'],
        pulumi.decodeString,
      ),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceConfig: pulumi.decodeOptionalObjectInput(
        map['serviceConfig'],
        ServiceConfig.fromMap,
      ),
    );
  }
}
