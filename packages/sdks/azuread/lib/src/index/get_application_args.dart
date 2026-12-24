// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_application_get_application_args_doc}
/// Arguments for getApplication.
/// {@endtemplate}
/// {@macro pulumi_index_get_application_get_application_args_doc}
class const GetApplicationArgs({
  /// Specifies the Client ID of the application.
  final pulumi.Input<String?>? clientId,

  /// Specifies the display name of the application.
  final pulumi.Input<String?>? displayName,

  /// Specifies any identifier URI of the application. See also the `identifierUris` attribute which contains a list of all identifier URIs for the application.
  ///
  /// &gt; One of `clientId`, `displayName`, `objectId`, or `identifierUri` must be specified.
  final pulumi.Input<String?>? identifierUri,

  /// Specifies the Object ID of the application.
  final pulumi.Input<String?>? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'displayName': ?displayName,
      'identifierUri': ?identifierUri,
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      identifierUri: pulumi.decodeOptionalInput(
        map['identifierUri'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
    );
  }
}
