// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appengine_v1beta_get_version_appengine_v1beta_args_doc}
/// Arguments for getVersion.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1beta_get_version_appengine_v1beta_args_doc}
class const GetVersionAppengineV1betaArgs({
  required final pulumi.Input<String> appId,
  final pulumi.Input<String?>? includeExtraData,
  required final pulumi.Input<String> serviceId,
  required final pulumi.Input<String> versionId,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'includeExtraData': ?includeExtraData,
      'serviceId': serviceId,
      'versionId': versionId,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      includeExtraData: pulumi.decodeOptionalInput(
        map['includeExtraData'],
        pulumi.decodeString,
      ),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
