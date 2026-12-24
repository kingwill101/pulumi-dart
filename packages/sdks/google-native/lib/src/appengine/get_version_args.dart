// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appengine_v1_get_version_args_doc}
/// Arguments for getVersion.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1_get_version_args_doc}
class const GetVersionArgs({
  required final pulumi.Input<String> appId,
  required final pulumi.Input<String> serviceId,
  required final pulumi.Input<String> versionId,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'serviceId': serviceId,
      'versionId': versionId,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
