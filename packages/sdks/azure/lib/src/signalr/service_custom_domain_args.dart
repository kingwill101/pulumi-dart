// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_signalr_service_custom_domain_service_custom_domain_args_doc}
/// The set of arguments for ServiceCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_signalr_service_custom_domain_service_custom_domain_args_doc}
class const ServiceCustomDomainArgs({
  /// Specifies the custom domain name of the SignalR Custom Domain. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Please ensure the custom domain name is included in the Subject Alternative Names of the selected SignalR Custom Certificate.
  required final pulumi.Input<String> domainName,

  /// Specifies the name of the SignalR Custom Domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the SignalR Custom Certificate ID of the SignalR Custom Domain. Changing this forces a new resource to be created.
  required final pulumi.Input<String> signalrCustomCertificateId,

  /// Specifies the SignalR ID of the SignalR Custom Domain. Changing this forces a new resource to be created.
  required final pulumi.Input<String> signalrServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'name': ?name,
      'signalrCustomCertificateId': signalrCustomCertificateId,
      'signalrServiceId': signalrServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      signalrCustomCertificateId: pulumi.decodeInput(
        map['signalrCustomCertificateId'],
        pulumi.decodeString,
      ),
      signalrServiceId: pulumi.decodeInput(
        map['signalrServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
