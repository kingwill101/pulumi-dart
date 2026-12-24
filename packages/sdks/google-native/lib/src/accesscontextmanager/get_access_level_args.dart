// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accesscontextmanager_v1_get_access_level_args_doc}
/// Arguments for getAccessLevel.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_v1_get_access_level_args_doc}
class const GetAccessLevelArgs({
  final pulumi.Input<String?>? accessLevelFormat,
  required final pulumi.Input<String> accessLevelId,
  required final pulumi.Input<String> accessPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevelFormat': ?accessLevelFormat,
      'accessLevelId': accessLevelId,
      'accessPolicyId': accessPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevelFormat: pulumi.decodeOptionalInput(
        map['accessLevelFormat'],
        pulumi.decodeString,
      ),
      accessLevelId: pulumi.decodeInput(
        map['accessLevelId'],
        pulumi.decodeString,
      ),
      accessPolicyId: pulumi.decodeInput(
        map['accessPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
