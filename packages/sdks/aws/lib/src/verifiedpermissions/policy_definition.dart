// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_definition_static.dart';
import 'policy_definition_template_linked.dart';

class const PolicyDefinition({
  /// Static policy statement. See Static below.
  final pulumi.Input<PolicyDefinitionStatic?>? static,

  /// Template linked policy. See Template Linked below.
  final pulumi.Input<PolicyDefinitionTemplateLinked?>? templateLinked,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'static':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyDefinitionStatic,
            Map<String, dynamic>
          >(static, (value) => value.toMap()),
      'templateLinked':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyDefinitionTemplateLinked,
            Map<String, dynamic>
          >(templateLinked, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      static: pulumi.decodeOptionalObjectInput(
        map['static'],
        PolicyDefinitionStatic.fromMap,
      ),
      templateLinked: pulumi.decodeOptionalObjectInput(
        map['templateLinked'],
        PolicyDefinitionTemplateLinked.fromMap,
      ),
    );
  }
}
