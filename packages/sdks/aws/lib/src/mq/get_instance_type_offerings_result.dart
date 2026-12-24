// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_type_offerings_broker_instance_option.dart';

/// Result data returned by getInstanceTypeOfferings.
class const GetInstanceTypeOfferingsResult({
  /// List of broker instance options. See `brokerInstanceOptions` Block below.
  final List<GetInstanceTypeOfferingsBrokerInstanceOption>?
  brokerInstanceOptions,

  /// Broker's engine type.
  final String? engineType,

  /// Broker's instance type.
  final String? hostInstanceType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Broker's storage type.
  final String? storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerInstanceOptions': ?switch (brokerInstanceOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceTypeOfferingsBrokerInstanceOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'engineType': ?engineType,
      'hostInstanceType': ?hostInstanceType,
      'id': ?id,
      'region': ?region,
      'storageType': ?storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerInstanceOptions: pulumi.decodeOptional(
        map['brokerInstanceOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTypeOfferingsBrokerInstanceOption.fromMap,
        ),
      ),
      engineType: pulumi.decodeOptional(map['engineType'], pulumi.decodeString),
      hostInstanceType: pulumi.decodeOptional(
        map['hostInstanceType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
    );
  }
}
