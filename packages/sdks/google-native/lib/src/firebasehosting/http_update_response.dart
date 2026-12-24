// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// A file you can add to your existing, non-Hosting hosting service that confirms your intent to allow Hosting's Certificate Authorities to create an SSL certificate for your domain.
class const HttpUpdateResponse({
  /// An error encountered during the last contents check. If null, the check completed successfully.
  required final pulumi.Input<StatusResponse> checkError,

  /// A text string to serve at the path.
  required final pulumi.Input<String> desired,

  /// Whether Hosting was able to find the required file contents on the specified path during its last check.
  required final pulumi.Input<String> discovered,

  /// The last time Hosting systems checked for the file contents.
  required final pulumi.Input<String> lastCheckTime,

  /// The path to the file.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkError':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            checkError,
            (value) => value.toMap(),
          ),
      'desired': desired,
      'discovered': discovered,
      'lastCheckTime': lastCheckTime,
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkError: pulumi.decodeObjectInput(
        map['checkError'],
        StatusResponse.fromMap,
      ),
      desired: pulumi.decodeInput(map['desired'], pulumi.decodeString),
      discovered: pulumi.decodeInput(map['discovered'], pulumi.decodeString),
      lastCheckTime: pulumi.decodeInput(
        map['lastCheckTime'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
