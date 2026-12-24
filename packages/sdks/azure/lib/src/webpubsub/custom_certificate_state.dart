// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomCertificate resources.
class const CustomCertificateState({
  /// The certificate version of the Web PubSub Custom Certificate.
  final pulumi.Input<String?>? certificateVersion,

  /// The certificate ID of the Web PubSub Custom Certificate. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Self assigned certificate is not supported and the provisioning status will fail.
  final pulumi.Input<String?>? customCertificateId,

  /// The name of the Web PubSub Custom Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Web PubSub ID of the Web PubSub Custom Certificate. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** custom certificate is only available for Web PubSub Premium tier. Please enable managed identity in the corresponding Web PubSub Service and give the managed identity access to the key vault, the required permission is Get Certificate and Secret.
  final pulumi.Input<String?>? webPubsubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateVersion': ?certificateVersion,
      'customCertificateId': ?customCertificateId,
      'name': ?name,
      'webPubsubId': ?webPubsubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateVersion: pulumi.decodeOptionalInput(
        map['certificateVersion'],
        pulumi.decodeString,
      ),
      customCertificateId: pulumi.decodeOptionalInput(
        map['customCertificateId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      webPubsubId: pulumi.decodeOptionalInput(
        map['webPubsubId'],
        pulumi.decodeString,
      ),
    );
  }
}
