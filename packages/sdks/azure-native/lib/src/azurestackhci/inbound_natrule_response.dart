// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_natrule_properties_response.dart';

/// Inbound nat rule properties
class const InboundNATRuleResponse({
  /// name of the inbound nat rule
  required final pulumi.Input<String> name,

  /// properties of the inbound nat rule
  required final pulumi.Input<InboundNATRulePropertiesResponse> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            InboundNATRulePropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        InboundNATRulePropertiesResponse.fromMap,
      ),
    );
  }
}
