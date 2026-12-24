// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsExternalLink({
  /// (Optional)
  final pulumi.Input<String?>? description,

  /// (Required)
  required final pulumi.Input<String> link,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'link': link};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      link: pulumi.decodeInput(map['link'], pulumi.decodeString),
    );
  }
}
