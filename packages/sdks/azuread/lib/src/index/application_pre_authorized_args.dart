// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_pre_authorized_application_pre_authorized_args_doc}
/// The set of arguments for ApplicationPreAuthorized.
/// {@endtemplate}
/// {@macro pulumi_index_application_pre_authorized_application_pre_authorized_args_doc}
class const ApplicationPreAuthorizedArgs({
  /// The resource ID of the application for which permissions are being authorized. Changing this field forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// The client ID of the application being authorized. Changing this field forces a new resource to be created.
  required final pulumi.Input<String> authorizedClientId,

  /// A set of permission scope IDs required by the authorized application.
  required final pulumi.Input<List<String>> permissionIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'authorizedClientId': authorizedClientId,
      'permissionIds': permissionIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      authorizedClientId: pulumi.decodeInput(
        map['authorizedClientId'],
        pulumi.decodeString,
      ),
      permissionIds: pulumi.decodeInput(
        map['permissionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
