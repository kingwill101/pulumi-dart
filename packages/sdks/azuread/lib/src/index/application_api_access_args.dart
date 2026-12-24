// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_api_access_application_api_access_args_doc}
/// The set of arguments for ApplicationApiAccess.
/// {@endtemplate}
/// {@macro pulumi_index_application_api_access_application_api_access_args_doc}
class const ApplicationApiAccessArgs({
  /// The client ID of the API to which access is being granted. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiClientId,

  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// A set of role IDs to be granted to the application, as published by the API.
  final pulumi.Input<List<String>?>? roleIds,

  /// A set of scope IDs to be granted to the application, as published by the API.
  ///
  /// &gt; At least one of `roleIds` or `scopeIds` must be specified.
  final pulumi.Input<List<String>?>? scopeIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiClientId': apiClientId,
      'applicationId': applicationId,
      'roleIds': ?roleIds,
      'scopeIds': ?scopeIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiClientId: pulumi.decodeInput(map['apiClientId'], pulumi.decodeString),
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      roleIds: pulumi.decodeOptionalInput(
        map['roleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopeIds: pulumi.decodeOptionalInput(
        map['scopeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
