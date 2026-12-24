// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an enrichment that your IoT hub applies to messages delivered to endpoints.
class const EnrichmentPropertiesResponse({
  /// The list of endpoints for which the enrichment is applied to the message.
  required final pulumi.Input<List<String>> endpointNames,

  /// The key or name for the enrichment property.
  required final pulumi.Input<String> key,

  /// The value for the enrichment property.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointNames': endpointNames,
      'key': key,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointNames: pulumi.decodeInput(
        map['endpointNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
