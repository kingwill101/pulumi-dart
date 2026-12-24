// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSupportedServicesSupportedService({
  /// True if the service is available on the restricted VIP. Services on the restricted VIP typically either support VPC Service Controls or are core infrastructure services required for the functioning of Google Cloud.
  required final pulumi.Input<bool> availableOnRestrictedVip,

  /// True if the service is supported with some limitations. Check [documentation](https://cloud.google.com/vpc-service-controls/docs/supported-products) for details.
  required final pulumi.Input<bool> knownLimitations,

  /// The service name or address of the supported service, such as `storage.googleapis.com`.
  required final pulumi.Input<String> name,

  /// The support stage of the service. Values are `GA`, `PREVIEW`, and `DEPRECATED`.
  required final pulumi.Input<String> serviceSupportStage,

  /// The support stage of the service.
  required final pulumi.Input<String> supportStage,

  /// The name of the supported product, such as 'Cloud Storage'.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableOnRestrictedVip': availableOnRestrictedVip,
      'knownLimitations': knownLimitations,
      'name': name,
      'serviceSupportStage': serviceSupportStage,
      'supportStage': supportStage,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableOnRestrictedVip: pulumi.decodeInput(
        map['availableOnRestrictedVip'],
        pulumi.decodeBool,
      ),
      knownLimitations: pulumi.decodeInput(
        map['knownLimitations'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serviceSupportStage: pulumi.decodeInput(
        map['serviceSupportStage'],
        pulumi.decodeString,
      ),
      supportStage: pulumi.decodeInput(
        map['supportStage'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
