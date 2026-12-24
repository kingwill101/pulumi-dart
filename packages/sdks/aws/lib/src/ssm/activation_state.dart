// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Activation resources.
class const ActivationState({
  /// The code the system generates when it processes the activation.
  final pulumi.Input<String?>? activationCode,

  /// The description of the resource that you want to register.
  final pulumi.Input<String?>? description,

  /// UTC timestamp in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) by which this activation request should expire. The default value is 24 hours from resource creation time. This provider will only perform drift detection of its value when present in a configuration.
  final pulumi.Input<String?>? expirationDate,

  /// If the current activation has expired.
  final pulumi.Input<bool?>? expired,

  /// The IAM Role to attach to the managed instance.
  final pulumi.Input<String?>? iamRole,

  /// The default name of the registered managed instance.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The number of managed instances that are currently registered using this activation.
  final pulumi.Input<int?>? registrationCount,

  /// The maximum number of managed instances you want to register. The default value is 1 instance.
  final pulumi.Input<int?>? registrationLimit,

  /// A map of tags to assign to the object. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationCode': ?activationCode,
      'description': ?description,
      'expirationDate': ?expirationDate,
      'expired': ?expired,
      'iamRole': ?iamRole,
      'name': ?name,
      'region': ?region,
      'registrationCount': ?registrationCount,
      'registrationLimit': ?registrationLimit,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationCode: pulumi.decodeOptionalInput(
        map['activationCode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      expired: pulumi.decodeOptionalInput(map['expired'], pulumi.decodeBool),
      iamRole: pulumi.decodeOptionalInput(map['iamRole'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registrationCount: pulumi.decodeOptionalInput(
        map['registrationCount'],
        pulumi.decodeInt,
      ),
      registrationLimit: pulumi.decodeOptionalInput(
        map['registrationLimit'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
