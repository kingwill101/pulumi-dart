// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regional_secret_managed_rotation_rotation_managed_rotation_status_error.dart';

class const RegionalSecretManagedRotationRotationManagedRotationStatus({
  /// (Output)
  /// Customer-facing issues that occurred during an asynchronous managed rotation, for example
  /// permission errors.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionalSecretManagedRotationRotationManagedRotationStatusError>?
  >?
  errors,

  /// (Output)
  /// Indicates whether the managed rotation is `ACTIVE` or `INACTIVE`.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionalSecretManagedRotationRotationManagedRotationStatusError
            >,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  RegionalSecretManagedRotationRotationManagedRotationStatusError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionalSecretManagedRotationRotationManagedRotationStatusError
              .fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
