// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeLicenseDetails({
  /// The invoice id for the volume license.
  final pulumi.Input<String?>? invoiceId,

  /// Describes the program year the volume license is for.
  final pulumi.Input<dynamic>? programYear,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invoiceId': ?invoiceId,
      'programYear': ?programYear,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      invoiceId: pulumi.decodeOptionalInput(
        map['invoiceId'],
        pulumi.decodeString,
      ),
      programYear: pulumi.decodeOptionalInput(
        map['programYear'],
        (value) => value,
      ),
    );
  }
}
