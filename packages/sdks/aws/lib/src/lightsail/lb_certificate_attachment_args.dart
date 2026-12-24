// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lightsail_lb_certificate_attachment_lb_certificate_attachment_args_doc}
/// The set of arguments for LbCertificateAttachment.
/// {@endtemplate}
/// {@macro pulumi_lightsail_lb_certificate_attachment_lb_certificate_attachment_args_doc}
class const LbCertificateAttachmentArgs({
  /// Name of your SSL/TLS certificate.
  required final pulumi.Input<String> certificateName,

  /// Name of the load balancer to which you want to associate the SSL/TLS certificate.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> lbName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'lbName': lbName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      lbName: pulumi.decodeInput(map['lbName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
