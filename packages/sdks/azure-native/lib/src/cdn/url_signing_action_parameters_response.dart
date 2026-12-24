// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'url_signing_param_identifier_response.dart';

/// Defines the parameters for the Url Signing action.
class const UrlSigningActionParametersResponse({
  /// Algorithm to use for URL signing
  final pulumi.Input<String?>? algorithm,

  /// Defines which query string parameters in the url to be considered for expires, key id etc.
  final pulumi.Input<List<UrlSigningParamIdentifierResponse>?>?
  parameterNameOverride,

  /// Expected value is 'DeliveryRuleUrlSigningActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'parameterNameOverride':
          ?pulumi.Input.mapOptionalInputValue<
            List<UrlSigningParamIdentifierResponse>,
            List<Map<String, dynamic>>
          >(
            parameterNameOverride,
            (value) =>
                pulumi.Input.encodeList<
                  UrlSigningParamIdentifierResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(
        map['algorithm'],
        pulumi.decodeString,
      ),
      parameterNameOverride: pulumi.decodeOptionalInput(
        map['parameterNameOverride'],
        (value) => pulumi.decodeObjectList(
          value,
          UrlSigningParamIdentifierResponse.fromMap,
        ),
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
