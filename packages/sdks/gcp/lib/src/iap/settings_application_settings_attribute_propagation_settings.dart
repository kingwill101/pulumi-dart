// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsApplicationSettingsAttributePropagationSettings({
  /// Whether the provided attribute propagation settings should be evaluated on user requests.
  /// If set to true, attributes returned from the expression will be propagated in the set output credentials.
  final pulumi.Input<bool?>? enable,

  /// Raw string CEL expression. Must return a list of attributes. A maximum of 45 attributes can
  /// be selected. Expressions can select different attribute types from attributes:
  /// attributes.saml_attributes, attributes.iap_attributes.
  final pulumi.Input<String?>? expression,

  /// Which output credentials attributes selected by the CEL expression should be propagated in.
  /// All attributes will be fully duplicated in each selected output credential.
  /// Possible values are:
  /// * `HEADER`: Propagate attributes in the headers with "x-goog-iap-attr-" prefix.
  /// * `JWT`: Propagate attributes in the JWT of the form:
  /// "additionalClaims": { "myAttribute": ["value1", "value2"] }
  /// * `RCTOKEN`: Propagate attributes in the RCToken of the form: "
  /// additionalClaims": { "myAttribute": ["value1", "value2"] }
  /// Each value may be one of: `HEADER`, `JWT`, `RCTOKEN`.
  final pulumi.Input<List<String>?>? outputCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': ?enable,
      'expression': ?expression,
      'outputCredentials': ?outputCredentials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      outputCredentials: pulumi.decodeOptionalInput(
        map['outputCredentials'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
