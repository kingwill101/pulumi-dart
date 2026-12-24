// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_definition_template_linked_principal.dart';
import 'policy_definition_template_linked_resource.dart';

class const PolicyDefinitionTemplateLinked({
  /// ID of the template.
  required final pulumi.Input<String> policyTemplateId,

  /// Principal of the template linked policy. See Principal below.
  final pulumi.Input<PolicyDefinitionTemplateLinkedPrincipal?>? principal,

  /// Resource of the template linked policy. See Resource below.
  final pulumi.Input<PolicyDefinitionTemplateLinkedResource?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyTemplateId': policyTemplateId,
      'principal':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyDefinitionTemplateLinkedPrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyDefinitionTemplateLinkedResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyTemplateId: pulumi.decodeInput(
        map['policyTemplateId'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeOptionalObjectInput(
        map['principal'],
        PolicyDefinitionTemplateLinkedPrincipal.fromMap,
      ),
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        PolicyDefinitionTemplateLinkedResource.fromMap,
      ),
    );
  }
}
