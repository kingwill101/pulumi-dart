// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_password_application_password_args_doc}
/// The set of arguments for ApplicationPassword.
/// {@endtemplate}
/// {@macro pulumi_index_application_password_application_password_args_doc}
class const ApplicationPasswordArgs({
  /// The resource ID of the application for which this password should be created. Changing this field forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// A display name for the password. Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? displayName,

  /// The end date until which the password is valid, formatted as an RFC3339 date string (e.g. `2018-01-01T01:02:03Z`). Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? endDate,

  /// A relative duration for which the password is valid until, for example `240h` (10 days) or `2400h30m`. Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? endDateRelative,

  /// A map of arbitrary key/value pairs that will force recreation of the password when they change, enabling password rotation based on external conditions such as a rotating timestamp. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? rotateWhenChanged,

  /// The start date from which the password is valid, formatted as an RFC3339 date string (e.g. `2018-01-01T01:02:03Z`). If this isn't specified, the current date is used.  Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? startDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'displayName': ?displayName,
      'endDate': ?endDate,
      'endDateRelative': ?endDateRelative,
      'rotateWhenChanged': ?rotateWhenChanged,
      'startDate': ?startDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      endDateRelative: pulumi.decodeOptionalInput(
        map['endDateRelative'],
        pulumi.decodeString,
      ),
      rotateWhenChanged: pulumi.decodeOptionalInput(
        map['rotateWhenChanged'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
    );
  }
}
