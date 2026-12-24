// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssoadmin_application_access_scope_application_access_scope_args_doc}
/// The set of arguments for ApplicationAccessScope.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_application_access_scope_application_access_scope_args_doc}
class const ApplicationAccessScopeArgs({
  /// Specifies the ARN of the application with the access scope with the targets to add or update.
  required final pulumi.Input<String> applicationArn,

  /// Specifies an array list of ARNs that represent the authorized targets for this access scope.
  final pulumi.Input<List<String>?>? authorizedTargets,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies the name of the access scope to be associated with the specified targets.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': applicationArn,
      'authorizedTargets': ?authorizedTargets,
      'region': ?region,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      authorizedTargets: pulumi.decodeOptionalInput(
        map['authorizedTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
