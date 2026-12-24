// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sdkvoice_sip_media_application_endpoints.dart';

/// {@template pulumi_chime_sdkvoice_sip_media_application_sdkvoice_sip_media_application_args_doc}
/// The set of arguments for SdkvoiceSipMediaApplication.
/// {@endtemplate}
/// {@macro pulumi_chime_sdkvoice_sip_media_application_sdkvoice_sip_media_application_args_doc}
class const SdkvoiceSipMediaApplicationArgs({
  /// The AWS Region in which the AWS Chime SDK Voice Sip Media Application is created.
  required final pulumi.Input<String> awsRegion,

  /// List of endpoints (Lambda ARNs) specified for the SIP media application. Currently, only one endpoint is supported. See `endpoints`.
  required final pulumi.Input<SdkvoiceSipMediaApplicationEndpoints> endpoints,

  /// The name of the AWS Chime SDK Voice Sip Media Application.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRegion': awsRegion,
      'endpoints':
          pulumi.Input.mapInputValue<
            SdkvoiceSipMediaApplicationEndpoints,
            Map<String, dynamic>
          >(endpoints, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeInput(map['awsRegion'], pulumi.decodeString),
      endpoints: pulumi.decodeObjectInput(
        map['endpoints'],
        SdkvoiceSipMediaApplicationEndpoints.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
