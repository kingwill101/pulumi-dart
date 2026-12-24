// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_list_global_rulestack_security_services_args_doc}
/// Arguments for listGlobalRulestackSecurityServices.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_list_global_rulestack_security_services_args_doc}
class const ListGlobalRulestackSecurityServicesArgs({
  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,
  final pulumi.Input<String?>? skip,
  final pulumi.Input<int?>? top,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalRulestackName': globalRulestackName,
      'skip': ?skip,
      'top': ?top,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeString),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
