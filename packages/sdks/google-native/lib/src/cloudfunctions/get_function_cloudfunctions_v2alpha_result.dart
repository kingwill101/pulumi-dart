// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_config_response_cloudfunctions_v2alpha.dart';
import 'event_trigger_response_cloudfunctions_v2alpha.dart';
import 'google_cloud_functions_v2alpha_state_message_response.dart';
import 'service_config_response_cloudfunctions_v2alpha.dart';

/// Result data returned by getFunction.
class const GetFunctionCloudfunctionsV2alphaResult({
  /// Describes the Build step of the function that builds a container from the given source.
  final BuildConfigResponseCloudfunctionsV2alpha? buildConfig,

  /// User-provided description of a function.
  final String? description,

  /// Describe whether the function is 1st Gen or 2nd Gen.
  final String? environment,

  /// An Eventarc trigger managed by Google Cloud Functions that fires events in response to a condition in another service.
  final EventTriggerResponseCloudfunctionsV2alpha? eventTrigger,

  /// [Preview] Resource name of a KMS crypto key (managed by the user) used to encrypt/decrypt function resources. It must match the pattern `projects/{project}/locations/{location}/keyRings/{key_ring}/cryptoKeys/{crypto_key}`.
  final String? kmsKeyName,

  /// Labels associated with this Cloud Function.
  final Map<String, String>? labels,

  /// A user-defined name of the function. Function names must be unique globally and match pattern `projects/*/locations/*/functions/*`
  final String? name,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// Describes the Service being deployed. Currently deploys services to Cloud Run (fully managed).
  final ServiceConfigResponseCloudfunctionsV2alpha? serviceConfig,

  /// State of the function.
  final String? state,

  /// State Messages for this Cloud Function.
  final List<GoogleCloudFunctionsV2alphaStateMessageResponse>? stateMessages,

  /// The last update timestamp of a Cloud Function.
  final String? updateTime,

  /// The deployed url for the function.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildConfig': ?buildConfig?.toMap(),
      'description': ?description,
      'environment': ?environment,
      'eventTrigger': ?eventTrigger?.toMap(),
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'name': ?name,
      'satisfiesPzs': ?satisfiesPzs,
      'serviceConfig': ?serviceConfig?.toMap(),
      'state': ?state,
      'stateMessages': ?switch (stateMessages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudFunctionsV2alphaStateMessageResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildConfig: pulumi.decodeNullableObject(
        map['buildConfig'],
        BuildConfigResponseCloudfunctionsV2alpha.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      eventTrigger: pulumi.decodeNullableObject(
        map['eventTrigger'],
        EventTriggerResponseCloudfunctionsV2alpha.fromMap,
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      serviceConfig: pulumi.decodeNullableObject(
        map['serviceConfig'],
        ServiceConfigResponseCloudfunctionsV2alpha.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateMessages: pulumi.decodeOptional(
        map['stateMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudFunctionsV2alphaStateMessageResponse.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
