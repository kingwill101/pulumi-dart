// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geneva_action_config_response.dart';

/// Geneva Actions policy configuration for Agent Space
class const GenevaActionsPolicyResponse({
  /// ACIS (Azure Container Instance Service) endpoint URL
  final pulumi.Input<String?>? acisEndpoint,

  /// Collection of allowed Geneva actions
  final pulumi.Input<List<GenevaActionConfigResponse>?>? allowedActions,

  /// Authentication mode for Geneva Actions
  final pulumi.Input<String?>? authenticationMode,

  /// Subject alternative name of the certificate used for authentication
  required final pulumi.Input<String> certificateSubjectAlternativeName,

  /// Subject name of the certificate used for authentication
  final pulumi.Input<String?>? certificateSubjectName,

  /// Client ID for authentication
  final pulumi.Input<String?>? clientId,

  /// Name of the Geneva extension
  required final pulumi.Input<String> extensionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acisEndpoint': ?acisEndpoint,
      'allowedActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GenevaActionConfigResponse>,
            List<Map<String, dynamic>>
          >(
            allowedActions,
            (value) =>
                pulumi.Input.encodeList<
                  GenevaActionConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authenticationMode': ?authenticationMode,
      'certificateSubjectAlternativeName': certificateSubjectAlternativeName,
      'certificateSubjectName': ?certificateSubjectName,
      'clientId': ?clientId,
      'extensionName': extensionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acisEndpoint: pulumi.decodeOptionalInput(
        map['acisEndpoint'],
        pulumi.decodeString,
      ),
      allowedActions: pulumi.decodeOptionalInput(
        map['allowedActions'],
        (value) =>
            pulumi.decodeObjectList(value, GenevaActionConfigResponse.fromMap),
      ),
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      certificateSubjectAlternativeName: pulumi.decodeInput(
        map['certificateSubjectAlternativeName'],
        pulumi.decodeString,
      ),
      certificateSubjectName: pulumi.decodeOptionalInput(
        map['certificateSubjectName'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      extensionName: pulumi.decodeInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
    );
  }
}
