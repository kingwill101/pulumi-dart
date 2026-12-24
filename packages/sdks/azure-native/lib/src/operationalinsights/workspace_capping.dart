// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The daily volume cap for ingestion.
class const WorkspaceCapping({
  /// The workspace daily quota for ingestion.
  final pulumi.Input<double?>? dailyQuotaGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dailyQuotaGb': ?dailyQuotaGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyQuotaGb: pulumi.decodeOptionalInput(
        map['dailyQuotaGb'],
        pulumi.decodeNumber,
      ),
    );
  }
}
