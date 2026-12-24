// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfig_get_environments_get_environments_args_doc}
/// Arguments for getEnvironments.
/// {@endtemplate}
/// {@macro pulumi_appconfig_get_environments_get_environments_args_doc}
class const GetEnvironmentsArgs({
  /// ID of the AppConfig Application.
  required final pulumi.Input<String> applicationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'applicationId': applicationId, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
