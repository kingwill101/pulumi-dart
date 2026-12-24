// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serverlessrepository_get_application_get_application_args_doc}
/// Arguments for getApplication.
/// {@endtemplate}
/// {@macro pulumi_serverlessrepository_get_application_get_application_args_doc}
class const GetApplicationArgs({
  /// ARN of the application.
  required final pulumi.Input<String> applicationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Requested version of the application. By default, retrieves the latest version.
  final pulumi.Input<String?>? semanticVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'region': ?region,
      'semanticVersion': ?semanticVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      semanticVersion: pulumi.decodeOptionalInput(
        map['semanticVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
