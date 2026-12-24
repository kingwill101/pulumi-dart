// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_registration_key_registration.dart';

/// Input properties used for looking up and filtering KeyRegistration resources.
class const KeyRegistrationState({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Registered keys. See `keyRegistration` Block.
  final pulumi.Input<List<KeyRegistrationKeyRegistration>?>? keyRegistrations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'keyRegistrations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeyRegistrationKeyRegistration>,
            List<Map<String, dynamic>>
          >(
            keyRegistrations,
            (value) =>
                pulumi.Input.encodeList<
                  KeyRegistrationKeyRegistration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      keyRegistrations: pulumi.decodeOptionalInput(
        map['keyRegistrations'],
        (value) => pulumi.decodeObjectList(
          value,
          KeyRegistrationKeyRegistration.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
