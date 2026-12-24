// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UsagePlanKey resources.
class const UsagePlanKeyState({
  /// Identifier of the API key resource.
  final pulumi.Input<String?>? keyId,

  /// Type of the API key resource. Currently, the valid key type is API_KEY.
  final pulumi.Input<String?>? keyType,

  /// Name of a usage plan key.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the usage plan resource representing to associate the key to.
  final pulumi.Input<String?>? usagePlanId,

  /// Value of a usage plan key.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': ?keyId,
      'keyType': ?keyType,
      'name': ?name,
      'region': ?region,
      'usagePlanId': ?usagePlanId,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      keyType: pulumi.decodeOptionalInput(map['keyType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      usagePlanId: pulumi.decodeOptionalInput(
        map['usagePlanId'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
