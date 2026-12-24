// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebasehosting_v1beta1_get_site_args_doc}
/// Arguments for getSite.
/// {@endtemplate}
/// {@macro pulumi_firebasehosting_v1beta1_get_site_args_doc}
class const GetSiteArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'siteId': siteId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
