// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_redirect.dart';

/// {@template pulumi_firebasehosting_v1beta1_domain_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_firebasehosting_v1beta1_domain_args_doc}
class const DomainArgs({
  /// The domain name of the association.
  required final pulumi.Input<String> domainName,

  /// If set, the domain should redirect with the provided parameters.
  final pulumi.Input<DomainRedirect?>? domainRedirect,
  final pulumi.Input<String?>? project,

  /// The site name of the association.
  required final pulumi.Input<String> site,
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'domainRedirect':
          ?pulumi.Input.mapOptionalInputValue<
            DomainRedirect,
            Map<String, dynamic>
          >(domainRedirect, (value) => value.toMap()),
      'project': ?project,
      'site': site,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainRedirect: pulumi.decodeOptionalObjectInput(
        map['domainRedirect'],
        DomainRedirect.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      site: pulumi.decodeInput(map['site'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
