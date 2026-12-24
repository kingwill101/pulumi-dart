// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'line_registration.dart';

/// The parameters to provide for the Line channel.
class const LineChannelProperties({
  /// The list of line channel registrations
  required final pulumi.Input<List<LineRegistration>> lineRegistrations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lineRegistrations':
          pulumi.Input.mapInputValue<
            List<LineRegistration>,
            List<Map<String, dynamic>>
          >(
            lineRegistrations,
            (value) =>
                pulumi.Input.encodeList<LineRegistration, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lineRegistrations: pulumi.decodeInput(
        map['lineRegistrations'],
        (value) => pulumi.decodeObjectList(value, LineRegistration.fromMap),
      ),
    );
  }
}
