// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_status_response.dart';

/// Reports the state and behavior of dependent services.
class const ServiceStatusesResponse({
  /// The state of the extension service on the Arc-enabled machine.
  final pulumi.Input<ServiceStatusResponse?>? extensionService,

  /// The state of the guest configuration service on the Arc-enabled machine.
  final pulumi.Input<ServiceStatusResponse?>? guestConfigurationService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionService':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceStatusResponse,
            Map<String, dynamic>
          >(extensionService, (value) => value.toMap()),
      'guestConfigurationService':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceStatusResponse,
            Map<String, dynamic>
          >(guestConfigurationService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionService: pulumi.decodeOptionalObjectInput(
        map['extensionService'],
        ServiceStatusResponse.fromMap,
      ),
      guestConfigurationService: pulumi.decodeOptionalObjectInput(
        map['guestConfigurationService'],
        ServiceStatusResponse.fromMap,
      ),
    );
  }
}
