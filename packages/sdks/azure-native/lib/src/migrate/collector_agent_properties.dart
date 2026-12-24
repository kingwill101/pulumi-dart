// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_body_agent_spn_properties.dart';

class const CollectorAgentProperties({
  final pulumi.Input<CollectorBodyAgentSpnProperties?>? spnDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'spnDetails':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorBodyAgentSpnProperties,
            Map<String, dynamic>
          >(spnDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spnDetails: pulumi.decodeOptionalObjectInput(
        map['spnDetails'],
        CollectorBodyAgentSpnProperties.fromMap,
      ),
    );
  }
}
