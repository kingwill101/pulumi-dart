// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_apicategory_args_doc}
/// Arguments for getApicategory.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_apicategory_args_doc}
class const GetApicategoryArgs({
  required final pulumi.Input<String> apicategoryId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apicategoryId': apicategoryId,
      'organizationId': organizationId,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apicategoryId: pulumi.decodeInput(
        map['apicategoryId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
