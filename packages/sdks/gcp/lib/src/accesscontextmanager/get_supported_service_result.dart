// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_supported_service_supported_method.dart';

/// Result data returned by getSupportedService.
class const GetSupportedServiceResult({
  /// True if the service is available on the restricted VIP. Services on the restricted VIP typically either support VPC Service Controls or are core infrastructure services required for the functioning of Google Cloud.
  final bool? availableOnRestrictedVip,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// True if the service is supported with some limitations. Check [documentation](https://cloud.google.com/vpc-service-controls/docs/supported-products) for details.
  final bool? knownLimitations,
  final String? serviceName,

  /// The support stage of the service. Values are `GA`, `PREVIEW`, and `DEPRECATED`.
  final String? serviceSupportStage,

  /// The support stage of the service.
  final String? supportStage,

  /// The list of supported methods for this service. Each method contains the following fields:
  final List<GetSupportedServiceSupportedMethod>? supportedMethods,

  /// The name of the supported product, such as 'Cloud Storage'.
  final String? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableOnRestrictedVip': ?availableOnRestrictedVip,
      'id': ?id,
      'knownLimitations': ?knownLimitations,
      'serviceName': ?serviceName,
      'serviceSupportStage': ?serviceSupportStage,
      'supportStage': ?supportStage,
      'supportedMethods': ?switch (supportedMethods) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSupportedServiceSupportedMethod,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableOnRestrictedVip: pulumi.decodeOptional(
        map['availableOnRestrictedVip'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      knownLimitations: pulumi.decodeOptional(
        map['knownLimitations'],
        pulumi.decodeBool,
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceSupportStage: pulumi.decodeOptional(
        map['serviceSupportStage'],
        pulumi.decodeString,
      ),
      supportStage: pulumi.decodeOptional(
        map['supportStage'],
        pulumi.decodeString,
      ),
      supportedMethods: pulumi.decodeOptional(
        map['supportedMethods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSupportedServiceSupportedMethod.fromMap,
        ),
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
    );
  }
}
