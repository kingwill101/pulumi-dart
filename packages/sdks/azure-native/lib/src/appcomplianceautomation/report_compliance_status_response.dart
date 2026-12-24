// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'overview_status_response.dart';

/// A list which includes all the compliance result for one report.
class const ReportComplianceStatusResponse({
  /// The Microsoft 365 certification name.
  required final pulumi.Input<OverviewStatusResponse> m365,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'm365':
          pulumi.Input.mapInputValue<
            OverviewStatusResponse,
            Map<String, dynamic>
          >(m365, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      m365: pulumi.decodeObjectInput(
        map['m365'],
        OverviewStatusResponse.fromMap,
      ),
    );
  }
}
