// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_supported_services_supported_service.dart';

/// Result data returned by getSupportedServices.
class const GetSupportedServicesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The list of VPC-SC supported services. Each service contains the following fields:
  final List<GetSupportedServicesSupportedService>? supportedServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'supportedServices': ?switch (supportedServices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSupportedServicesSupportedService,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      supportedServices: pulumi.decodeOptional(
        map['supportedServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSupportedServicesSupportedService.fromMap,
        ),
      ),
    );
  }
}
