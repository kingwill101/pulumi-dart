// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lightsail_lb_attachment_lb_attachment_args_doc}
/// The set of arguments for LbAttachment.
/// {@endtemplate}
/// {@macro pulumi_lightsail_lb_attachment_lb_attachment_args_doc}
class const LbAttachmentArgs({
  /// Name of the instance to attach to the load balancer.
  required final pulumi.Input<String> instanceName,

  /// Name of the Lightsail load balancer.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> lbName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'lbName': lbName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      lbName: pulumi.decodeInput(map['lbName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
