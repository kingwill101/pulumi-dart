// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_esc_open_environment_request_args_doc}
/// The set of arguments for OpenEnvironmentRequest.
/// {@endtemplate}
/// {@macro pulumi_api_esc_open_environment_request_args_doc}
class const OpenEnvironmentRequestArgs({
  /// Total duration that the resulting grant can be used to access the environment open endpoint (after first open)
  required final pulumi.Input<int> accessDurationSeconds,

  /// The change request ID
  final pulumi.Input<String?>? changeRequestId,

  /// The environment name
  required final pulumi.Input<String> envName,

  /// Time from application of the request until the resulting grant expires
  required final pulumi.Input<int> grantExpirationSeconds,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessDurationSeconds': accessDurationSeconds,
      'changeRequestId': ?changeRequestId,
      'envName': envName,
      'grantExpirationSeconds': grantExpirationSeconds,
      'orgName': orgName,
      'projectName': projectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessDurationSeconds: pulumi.decodeInput(
        map['accessDurationSeconds'],
        pulumi.decodeInt,
      ),
      changeRequestId: pulumi.decodeOptionalInput(
        map['changeRequestId'],
        pulumi.decodeString,
      ),
      envName: pulumi.decodeInput(map['envName'], pulumi.decodeString),
      grantExpirationSeconds: pulumi.decodeInput(
        map['grantExpirationSeconds'],
        pulumi.decodeInt,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
    );
  }
}
