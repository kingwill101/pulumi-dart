// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_ip_ranges_get_ip_ranges_args_doc}
/// Arguments for getIpRanges.
/// {@endtemplate}
/// {@macro pulumi_index_get_ip_ranges_get_ip_ranges_args_doc}
class const GetIpRangesArgs({
  final pulumi.Input<String?>? id,

  /// Filter IP ranges by regions (or include all regions, if
  /// omitted). Valid items are `global` (for `cloudfront`) as well as all AWS regions
  /// (e.g., `eu-central-1`)
  final pulumi.Input<List<String>?>? regions,

  /// Filter IP ranges by services. Valid items are `amazon`
  /// (for amazon.com), `amazonConnect`, `apiGateway`, `cloud9`, `cloudfront`,
  /// `codebuild`, `dynamodb`, `ec2`, `ec2InstanceConnect`, `globalaccelerator`,
  /// `route53`, `route53Healthchecks`, `s3` and `workspacesGateways`. See the
  /// [`service` attribute](https://docs.aws.amazon.com/general/latest/gr/aws-ip-ranges.html#aws-ip-syntax) documentation for other possible values.
  ///
  /// &gt; **NOTE:** If the specified combination of regions and services does not yield any
  /// CIDR blocks, this call will fail.
  required final pulumi.Input<List<String>> services,

  /// Custom URL for source JSON file. Syntax must match [AWS IP Address Ranges documentation](https://docs.aws.amazon.com/general/latest/gr/aws-ip-ranges.html). Defaults to `https://ip-ranges.amazonaws.com/ip-ranges.json`.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'regions': ?regions,
      'services': services,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      services: pulumi.decodeInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
