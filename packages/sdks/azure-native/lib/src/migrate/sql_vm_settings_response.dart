// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL VM assessment settings.
class const SqlVmSettingsResponse({
  /// Gets or sets the Azure VM families (calling instance series to keep it
  /// consistent with other targets).
  final pulumi.Input<List<String>?>? instanceSeries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceSeries': ?instanceSeries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSeries: pulumi.decodeOptionalInput(
        map['instanceSeries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
