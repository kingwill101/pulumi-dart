// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTemplatesTemplate({
  /// Indicates whether the quota is global.
  required final pulumi.Input<bool> globalQuota,

  /// Quota identifier.
  required final pulumi.Input<String> quotaCode,

  /// Quota name.
  required final pulumi.Input<String> quotaName,

  /// AWS Region to which the quota increases apply. Use `aws.getRegion` instead.
  required final pulumi.Input<String> region,

  /// Service identifier.
  required final pulumi.Input<String> serviceCode,

  /// Service name.
  required final pulumi.Input<String> serviceName,

  /// Unit of measurement.
  required final pulumi.Input<String> unit,

  /// The new, increased value for the quota.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalQuota': globalQuota,
      'quotaCode': quotaCode,
      'quotaName': quotaName,
      'region': region,
      'serviceCode': serviceCode,
      'serviceName': serviceName,
      'unit': unit,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalQuota: pulumi.decodeInput(map['globalQuota'], pulumi.decodeBool),
      quotaCode: pulumi.decodeInput(map['quotaCode'], pulumi.decodeString),
      quotaName: pulumi.decodeInput(map['quotaName'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      serviceCode: pulumi.decodeInput(map['serviceCode'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
