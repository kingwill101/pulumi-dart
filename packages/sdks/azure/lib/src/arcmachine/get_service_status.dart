// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_status_extension_service.dart';
import 'get_service_status_guest_configuration_service.dart';

class const GetServiceStatus({
  /// A `extensionService` block as defined above.
  required final pulumi.Input<List<GetServiceStatusExtensionService>>
  extensionServices,

  /// A `guestConfigurationService` block as defined above.
  required final pulumi.Input<List<GetServiceStatusGuestConfigurationService>>
  guestConfigurationServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionServices':
          pulumi.Input.mapInputValue<
            List<GetServiceStatusExtensionService>,
            List<Map<String, dynamic>>
          >(
            extensionServices,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceStatusExtensionService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'guestConfigurationServices':
          pulumi.Input.mapInputValue<
            List<GetServiceStatusGuestConfigurationService>,
            List<Map<String, dynamic>>
          >(
            guestConfigurationServices,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceStatusGuestConfigurationService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionServices: pulumi.decodeInput(
        map['extensionServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceStatusExtensionService.fromMap,
        ),
      ),
      guestConfigurationServices: pulumi.decodeInput(
        map['guestConfigurationServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceStatusGuestConfigurationService.fromMap,
        ),
      ),
    );
  }
}
