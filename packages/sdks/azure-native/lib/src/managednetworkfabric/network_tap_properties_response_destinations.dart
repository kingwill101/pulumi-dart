// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'isolation_domain_properties_response.dart';

/// Destination.
class const NetworkTapPropertiesResponseDestinations({
  /// The destination Id. ARM Resource ID of either NNI or Internal Networks.
  required final pulumi.Input<String> destinationId,

  /// ARM Resource ID of destination Tap Rule that contains match configurations.
  final pulumi.Input<String?>? destinationTapRuleId,

  /// Type of destination. Input can be IsolationDomain or Direct.
  required final pulumi.Input<String> destinationType,

  /// Isolation Domain Properties.
  final pulumi.Input<IsolationDomainPropertiesResponse?>?
  isolationDomainProperties,

  /// Destination name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationId': destinationId,
      'destinationTapRuleId': ?destinationTapRuleId,
      'destinationType': destinationType,
      'isolationDomainProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IsolationDomainPropertiesResponse,
            Map<String, dynamic>
          >(isolationDomainProperties, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationId: pulumi.decodeInput(
        map['destinationId'],
        pulumi.decodeString,
      ),
      destinationTapRuleId: pulumi.decodeOptionalInput(
        map['destinationTapRuleId'],
        pulumi.decodeString,
      ),
      destinationType: pulumi.decodeInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
      isolationDomainProperties: pulumi.decodeOptionalObjectInput(
        map['isolationDomainProperties'],
        IsolationDomainPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
