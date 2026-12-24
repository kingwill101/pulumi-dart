// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'url_signing_param_identifier.dart';

/// Defines the parameters for the Url Signing action.
class const UrlSigningActionParameters({
  /// Algorithm to use for URL signing
  final pulumi.Input<dynamic>? algorithm,

  /// Defines which query string parameters in the url to be considered for expires, key id etc.
  final pulumi.Input<List<UrlSigningParamIdentifier>?>? parameterNameOverride,

  /// Expected value is 'DeliveryRuleUrlSigningActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'parameterNameOverride':
          ?pulumi.Input.mapOptionalInputValue<
            List<UrlSigningParamIdentifier>,
            List<Map<String, dynamic>>
          >(
            parameterNameOverride,
            (value) =>
                pulumi.Input.encodeList<
                  UrlSigningParamIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(map['algorithm'], (value) => value),
      parameterNameOverride: pulumi.decodeOptionalInput(
        map['parameterNameOverride'],
        (value) =>
            pulumi.decodeObjectList(value, UrlSigningParamIdentifier.fromMap),
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
