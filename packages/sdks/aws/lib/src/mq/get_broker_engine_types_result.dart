// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_broker_engine_types_broker_engine_type.dart';

/// Result data returned by getBrokerEngineTypes.
class const GetBrokerEngineTypesResult({
  /// List of available engine types and versions. See `brokerEngineTypes` Block.
  final List<GetBrokerEngineTypesBrokerEngineType>? brokerEngineTypes,

  /// Broker's engine type.
  final String? engineType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerEngineTypes': ?switch (brokerEngineTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBrokerEngineTypesBrokerEngineType,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'engineType': ?engineType,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerEngineTypes: pulumi.decodeOptional(
        map['brokerEngineTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBrokerEngineTypesBrokerEngineType.fromMap,
        ),
      ),
      engineType: pulumi.decodeOptional(map['engineType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
