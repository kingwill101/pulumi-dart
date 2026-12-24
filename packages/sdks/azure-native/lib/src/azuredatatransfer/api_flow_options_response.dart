// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties specific to API Flow Type
class const ApiFlowOptionsResponse({
  /// Remote Calling Mode in the Azure Data Transfer API Flow, which describes how the API Flow will be invoked
  final pulumi.Input<String?>? apiMode,

  /// Optional field to override the audience of the remote endpoint. The property has reached end of life support starting version 2025-05-30-preview. Please create and use the authentication property instead.
  final pulumi.Input<String?>? audienceOverride,

  /// Unique CNAME to represent the Azure Data Transfer API Flow instance
  final pulumi.Input<String?>? cname,

  /// Determines which identity to use for extracting the user token for Azure Data Transfer API Flow. The property has reached end of life support starting version 2025-05-30-preview. Please create and use the authentication property instead.
  final pulumi.Input<String?>? identityTranslation,

  /// Remote stub app registration Client ID. The property has reached end of life support starting version 2025-05-30-preview. Please create and use the authentication property instead.
  final pulumi.Input<String?>? remoteCallingModeClientId,

  /// Remote host to which communication needs to be made. The property has reached end of life support starting version 2025-05-30-preview. Please create and use the remoteEndpointSettings.endpoint property instead.
  final pulumi.Input<String?>? remoteEndpoint,

  /// Sender's app user assigned Manage Identity client ID. The property has reached end of life support starting version 2025-05-30-preview. Please create and use the authentication property instead.
  final pulumi.Input<String?>? senderClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiMode': ?apiMode,
      'audienceOverride': ?audienceOverride,
      'cname': ?cname,
      'identityTranslation': ?identityTranslation,
      'remoteCallingModeClientId': ?remoteCallingModeClientId,
      'remoteEndpoint': ?remoteEndpoint,
      'senderClientId': ?senderClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiMode: pulumi.decodeOptionalInput(map['apiMode'], pulumi.decodeString),
      audienceOverride: pulumi.decodeOptionalInput(
        map['audienceOverride'],
        pulumi.decodeString,
      ),
      cname: pulumi.decodeOptionalInput(map['cname'], pulumi.decodeString),
      identityTranslation: pulumi.decodeOptionalInput(
        map['identityTranslation'],
        pulumi.decodeString,
      ),
      remoteCallingModeClientId: pulumi.decodeOptionalInput(
        map['remoteCallingModeClientId'],
        pulumi.decodeString,
      ),
      remoteEndpoint: pulumi.decodeOptionalInput(
        map['remoteEndpoint'],
        pulumi.decodeString,
      ),
      senderClientId: pulumi.decodeOptionalInput(
        map['senderClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
