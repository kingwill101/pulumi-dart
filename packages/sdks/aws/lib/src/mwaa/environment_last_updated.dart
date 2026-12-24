// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_last_updated_error.dart';

class const EnvironmentLastUpdated({
  /// Date and time the environment was last updated.
  final pulumi.Input<String?>? createdAt,

  /// Error that occurred during the last update, if any. See `last_updated.error` Block for details.
  final pulumi.Input<List<EnvironmentLastUpdatedError>?>? errors,

  /// Status of the last update.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentLastUpdatedError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentLastUpdatedError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentLastUpdatedError.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
