// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_url_dispatch_rules_dispatch_rule.dart';

/// {@template pulumi_appengine_application_url_dispatch_rules_application_url_dispatch_rules_args_doc}
/// The set of arguments for ApplicationUrlDispatchRules.
/// {@endtemplate}
/// {@macro pulumi_appengine_application_url_dispatch_rules_application_url_dispatch_rules_args_doc}
class const ApplicationUrlDispatchRulesArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Rules to match an HTTP request and dispatch that request to a service.
  /// Structure is documented below.
  required final pulumi.Input<List<ApplicationUrlDispatchRulesDispatchRule>>
  dispatchRules,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'dispatchRules':
          pulumi.Input.mapInputValue<
            List<ApplicationUrlDispatchRulesDispatchRule>,
            List<Map<String, dynamic>>
          >(
            dispatchRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationUrlDispatchRulesDispatchRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      dispatchRules: pulumi.decodeInput(
        map['dispatchRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationUrlDispatchRulesDispatchRule.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
