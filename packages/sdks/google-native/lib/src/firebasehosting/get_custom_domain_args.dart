// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebasehosting_v1beta1_get_custom_domain_args_doc}
/// Arguments for getCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_firebasehosting_v1beta1_get_custom_domain_args_doc}
class const GetCustomDomainArgs({
  required final pulumi.Input<String> customDomainId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomainId': customDomainId,
      'project': ?project,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomainId: pulumi.decodeInput(
        map['customDomainId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
