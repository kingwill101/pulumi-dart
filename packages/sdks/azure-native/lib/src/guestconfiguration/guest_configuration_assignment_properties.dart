// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_configuration_navigation.dart';

/// Guest configuration assignment properties.
class const GuestConfigurationAssignmentProperties({
  /// The source which initiated the guest configuration assignment. Ex: Azure Policy
  final pulumi.Input<String?>? context,

  /// The guest configuration to assign.
  final pulumi.Input<GuestConfigurationNavigation?>? guestConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'guestConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GuestConfigurationNavigation,
            Map<String, dynamic>
          >(guestConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      guestConfiguration: pulumi.decodeOptionalObjectInput(
        map['guestConfiguration'],
        GuestConfigurationNavigation.fromMap,
      ),
    );
  }
}
