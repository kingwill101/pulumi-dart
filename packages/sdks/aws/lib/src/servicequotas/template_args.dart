// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicequotas_template_template_args_doc}
/// The set of arguments for Template.
/// {@endtemplate}
/// {@macro pulumi_servicequotas_template_template_args_doc}
class const TemplateArgs({
  /// AWS Region to which the template applies.
  final pulumi.Input<String?>? awsRegion,

  /// Quota identifier. To find the quota code for a specific quota, use the aws.servicequotas.ServiceQuota data source.
  required final pulumi.Input<String> quotaCode,

  /// AWS Region to which the template applies. Use `aws.getRegion` instead.
  final pulumi.Input<String?>? region,

  /// Service identifier. To find the service code value for an AWS service, use the aws.servicequotas.getService data source.
  required final pulumi.Input<String> serviceCode,

  /// The new, increased value for the quota.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRegion': ?awsRegion,
      'quotaCode': quotaCode,
      'region': ?region,
      'serviceCode': serviceCode,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      quotaCode: pulumi.decodeInput(map['quotaCode'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceCode: pulumi.decodeInput(map['serviceCode'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
