// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_registration_key_registration.dart';

/// {@template pulumi_quicksight_key_registration_key_registration_args_doc}
/// The set of arguments for KeyRegistration.
/// {@endtemplate}
/// {@macro pulumi_quicksight_key_registration_key_registration_args_doc}
class const KeyRegistrationArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Registered keys. See `keyRegistration` Block.
  required final pulumi.Input<List<KeyRegistrationKeyRegistration>>
  keyRegistrations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'keyRegistrations':
          pulumi.Input.mapInputValue<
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
      keyRegistrations: pulumi.decodeInput(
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
