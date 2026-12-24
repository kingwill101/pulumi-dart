// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Template resources.
class const TemplateState({
  /// AWS Region to which the template applies.
  final pulumi.Input<String?>? awsRegion,

  /// Indicates whether the quota is global.
  final pulumi.Input<bool?>? globalQuota,

  /// Quota identifier. To find the quota code for a specific quota, use the aws.servicequotas.ServiceQuota data source.
  final pulumi.Input<String?>? quotaCode,

  /// Quota name.
  final pulumi.Input<String?>? quotaName,

  /// AWS Region to which the template applies. Use `aws.getRegion` instead.
  final pulumi.Input<String?>? region,

  /// Service identifier. To find the service code value for an AWS service, use the aws.servicequotas.getService data source.
  final pulumi.Input<String?>? serviceCode,

  /// Service name.
  final pulumi.Input<String?>? serviceName,

  /// Unit of measurement.
  final pulumi.Input<String?>? unit,

  /// The new, increased value for the quota.
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRegion': ?awsRegion,
      'globalQuota': ?globalQuota,
      'quotaCode': ?quotaCode,
      'quotaName': ?quotaName,
      'region': ?region,
      'serviceCode': ?serviceCode,
      'serviceName': ?serviceName,
      'unit': ?unit,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      globalQuota: pulumi.decodeOptionalInput(
        map['globalQuota'],
        pulumi.decodeBool,
      ),
      quotaCode: pulumi.decodeOptionalInput(
        map['quotaCode'],
        pulumi.decodeString,
      ),
      quotaName: pulumi.decodeOptionalInput(
        map['quotaName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceCode: pulumi.decodeOptionalInput(
        map['serviceCode'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}
