// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomDomain resources.
class const CustomDomainState({
  /// Specifies the custom domain name of the Web PubSub Custom Domain. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Please ensure the custom domain name is included in the Subject Alternative Names of the selected Web PubSub Custom Certificate.
  final pulumi.Input<String?>? domainName,

  /// Specifies the name of the Web PubSub Custom Domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Web PubSub Custom Certificate ID of the Web PubSub Custom Domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? webPubsubCustomCertificateId,

  /// Specifies the Web PubSub ID of the Web PubSub Custom Domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? webPubsubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'name': ?name,
      'webPubsubCustomCertificateId': ?webPubsubCustomCertificateId,
      'webPubsubId': ?webPubsubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      webPubsubCustomCertificateId: pulumi.decodeOptionalInput(
        map['webPubsubCustomCertificateId'],
        pulumi.decodeString,
      ),
      webPubsubId: pulumi.decodeOptionalInput(
        map['webPubsubId'],
        pulumi.decodeString,
      ),
    );
  }
}
