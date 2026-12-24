// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alb_listener_certificate_listener_certificate_args_doc}
/// The set of arguments for ListenerCertificate.
/// {@endtemplate}
/// {@macro pulumi_alb_listener_certificate_listener_certificate_args_doc}
class const ListenerCertificateArgs({
  /// The ARN of the certificate to attach to the listener.
  required final pulumi.Input<String> certificateArn,

  /// The ARN of the listener to which to attach the certificate.
  required final pulumi.Input<String> listenerArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': certificateArn,
      'listenerArn': listenerArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      listenerArn: pulumi.decodeInput(map['listenerArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
