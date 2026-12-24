// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the final state "abort" and associated resource.
class const AbortInfoResponseNetworkmanagementV1beta1({
  /// Causes that the analysis is aborted.
  required final pulumi.Input<String> cause,

  /// List of project IDs that the user has specified in the request but does not have permission to access network configs. Analysis is aborted in this case with the PERMISSION_DENIED cause.
  required final pulumi.Input<List<String>> projectsMissingPermission,

  /// URI of the resource that caused the abort.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cause': cause,
      'projectsMissingPermission': projectsMissingPermission,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cause: pulumi.decodeInput(map['cause'], pulumi.decodeString),
      projectsMissingPermission: pulumi.decodeInput(
        map['projectsMissingPermission'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
