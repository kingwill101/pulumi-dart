// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wire_group_endpoint_interconnect.dart';

class const WireGroupEndpoint({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> endpoint,

  /// Structure is documented below.
  final pulumi.Input<List<WireGroupEndpointInterconnect>?>? interconnects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'interconnects':
          ?pulumi.Input.mapOptionalInputValue<
            List<WireGroupEndpointInterconnect>,
            List<Map<String, dynamic>>
          >(
            interconnects,
            (value) =>
                pulumi.Input.encodeList<
                  WireGroupEndpointInterconnect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      interconnects: pulumi.decodeOptionalInput(
        map['interconnects'],
        (value) => pulumi.decodeObjectList(
          value,
          WireGroupEndpointInterconnect.fromMap,
        ),
      ),
    );
  }
}
