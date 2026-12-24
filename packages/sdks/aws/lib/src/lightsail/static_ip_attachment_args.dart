// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lightsail_static_ip_attachment_static_ip_attachment_args_doc}
/// The set of arguments for StaticIpAttachment.
/// {@endtemplate}
/// {@macro pulumi_lightsail_static_ip_attachment_static_ip_attachment_args_doc}
class const StaticIpAttachmentArgs({
  /// Name of the Lightsail instance to attach the IP to.
  required final pulumi.Input<String> instanceName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the allocated static IP.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> staticIpName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'region': ?region,
      'staticIpName': staticIpName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      staticIpName: pulumi.decodeInput(
        map['staticIpName'],
        pulumi.decodeString,
      ),
    );
  }
}
