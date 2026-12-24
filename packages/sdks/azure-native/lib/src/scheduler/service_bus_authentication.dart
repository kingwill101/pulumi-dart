// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_bus_authentication_type.dart';

class const ServiceBusAuthentication({
  /// Gets or sets the SAS key.
  final pulumi.Input<String?>? sasKey,

  /// Gets or sets the SAS key name.
  final pulumi.Input<String?>? sasKeyName,

  /// Gets or sets the authentication type.
  final pulumi.Input<ServiceBusAuthenticationType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sasKey': ?sasKey,
      'sasKeyName': ?sasKeyName,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusAuthenticationType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasKey: pulumi.decodeOptionalInput(map['sasKey'], pulumi.decodeString),
      sasKeyName: pulumi.decodeOptionalInput(
        map['sasKeyName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ServiceBusAuthenticationType.fromValue,
      ),
    );
  }
}
