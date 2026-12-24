// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_status.dart';

/// Reports the state and behavior of dependent services.
class const ServiceStatuses({
  /// The state of the extension service on the Arc-enabled machine.
  final pulumi.Input<ServiceStatus?>? extensionService,

  /// The state of the guest configuration service on the Arc-enabled machine.
  final pulumi.Input<ServiceStatus?>? guestConfigurationService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionService':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceStatus,
            Map<String, dynamic>
          >(extensionService, (value) => value.toMap()),
      'guestConfigurationService':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceStatus,
            Map<String, dynamic>
          >(guestConfigurationService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionService: pulumi.decodeOptionalObjectInput(
        map['extensionService'],
        ServiceStatus.fromMap,
      ),
      guestConfigurationService: pulumi.decodeOptionalObjectInput(
        map['guestConfigurationService'],
        ServiceStatus.fromMap,
      ),
    );
  }
}
