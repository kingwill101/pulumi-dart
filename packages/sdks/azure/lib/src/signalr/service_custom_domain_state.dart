// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServiceCustomDomain resources.
class const ServiceCustomDomainState({
  /// Specifies the custom domain name of the SignalR Custom Domain. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Please ensure the custom domain name is included in the Subject Alternative Names of the selected SignalR Custom Certificate.
  final pulumi.Input<String?>? domainName,

  /// Specifies the name of the SignalR Custom Domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the SignalR Custom Certificate ID of the SignalR Custom Domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? signalrCustomCertificateId,

  /// Specifies the SignalR ID of the SignalR Custom Domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? signalrServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'name': ?name,
      'signalrCustomCertificateId': ?signalrCustomCertificateId,
      'signalrServiceId': ?signalrServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      signalrCustomCertificateId: pulumi.decodeOptionalInput(
        map['signalrCustomCertificateId'],
        pulumi.decodeString,
      ),
      signalrServiceId: pulumi.decodeOptionalInput(
        map['signalrServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
