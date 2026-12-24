// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_natrule_properties.dart';

/// Inbound nat rule properties
class const InboundNATRule({
  /// name of the inbound nat rule
  required final pulumi.Input<String> name,

  /// properties of the inbound nat rule
  required final pulumi.Input<InboundNATRuleProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            InboundNATRuleProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        InboundNATRuleProperties.fromMap,
      ),
    );
  }
}
