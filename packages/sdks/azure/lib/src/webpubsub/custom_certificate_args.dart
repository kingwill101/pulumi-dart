// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_webpubsub_custom_certificate_custom_certificate_args_doc}
/// The set of arguments for CustomCertificate.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_custom_certificate_custom_certificate_args_doc}
class const CustomCertificateArgs({
  /// The certificate ID of the Web PubSub Custom Certificate. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Self assigned certificate is not supported and the provisioning status will fail.
  required final pulumi.Input<String> customCertificateId,

  /// The name of the Web PubSub Custom Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Web PubSub ID of the Web PubSub Custom Certificate. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** custom certificate is only available for Web PubSub Premium tier. Please enable managed identity in the corresponding Web PubSub Service and give the managed identity access to the key vault, the required permission is Get Certificate and Secret.
  required final pulumi.Input<String> webPubsubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCertificateId': customCertificateId,
      'name': ?name,
      'webPubsubId': webPubsubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCertificateId: pulumi.decodeInput(
        map['customCertificateId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      webPubsubId: pulumi.decodeInput(map['webPubsubId'], pulumi.decodeString),
    );
  }
}
