// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_environment_infrastructure_spec.dart';
import 'google_cloud_dataplex_v1_environment_session_spec.dart';

/// {@template pulumi_dataplex_v1_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_environment_args_doc}
class const EnvironmentArgs({
  /// Optional. Description of the environment.
  final pulumi.Input<String?>? description,

  /// Optional. User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// Required. Environment identifier. * Must contain only lowercase letters, numbers and hyphens. * Must start with a letter. * Must be between 1-63 characters. * Must end with a number or a letter. * Must be unique within the lake.
  required final pulumi.Input<String> environmentId,

  /// Infrastructure specification for the Environment.
  required final pulumi.Input<
    GoogleCloudDataplexV1EnvironmentInfrastructureSpec
  >
  infrastructureSpec,

  /// Optional. User defined labels for the environment.
  final pulumi.Input<Map<String, String>?>? labels,
  required final pulumi.Input<String> lakeId,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. Configuration for sessions created for this environment.
  final pulumi.Input<GoogleCloudDataplexV1EnvironmentSessionSpec?>? sessionSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'environmentId': environmentId,
      'infrastructureSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1EnvironmentInfrastructureSpec,
            Map<String, dynamic>
          >(infrastructureSpec, (value) => value.toMap()),
      'labels': ?labels,
      'lakeId': lakeId,
      'location': ?location,
      'project': ?project,
      'sessionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1EnvironmentSessionSpec,
            Map<String, dynamic>
          >(sessionSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      infrastructureSpec: pulumi.decodeObjectInput(
        map['infrastructureSpec'],
        GoogleCloudDataplexV1EnvironmentInfrastructureSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lakeId: pulumi.decodeInput(map['lakeId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sessionSpec: pulumi.decodeOptionalObjectInput(
        map['sessionSpec'],
        GoogleCloudDataplexV1EnvironmentSessionSpec.fromMap,
      ),
    );
  }
}
