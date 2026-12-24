// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_info_response.dart';

/// The properties of the source code repository.
class const SourcePropertiesResponse({
  /// The branch name of the source code.
  final pulumi.Input<String?>? branch,

  /// The full URL to the source code repository
  required final pulumi.Input<String> repositoryUrl,

  /// The authorization properties for accessing the source code repository and to set up
  /// webhooks for notifications.
  final pulumi.Input<AuthInfoResponse?>? sourceControlAuthProperties,

  /// The type of source control service.
  required final pulumi.Input<String> sourceControlType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'repositoryUrl': repositoryUrl,
      'sourceControlAuthProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AuthInfoResponse,
            Map<String, dynamic>
          >(sourceControlAuthProperties, (value) => value.toMap()),
      'sourceControlType': sourceControlType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      repositoryUrl: pulumi.decodeInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      sourceControlAuthProperties: pulumi.decodeOptionalObjectInput(
        map['sourceControlAuthProperties'],
        AuthInfoResponse.fromMap,
      ),
      sourceControlType: pulumi.decodeInput(
        map['sourceControlType'],
        pulumi.decodeString,
      ),
    );
  }
}
