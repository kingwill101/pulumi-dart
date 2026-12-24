// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'non_compliant_file.dart';

/// An indication that the compliance checks in the associated ComplianceNote were not satisfied for particular resources or a specified reason.
class const ComplianceOccurrence({
  final pulumi.Input<String?>? nonComplianceReason,
  final pulumi.Input<List<NonCompliantFile>?>? nonCompliantFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonComplianceReason': ?nonComplianceReason,
      'nonCompliantFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<NonCompliantFile>,
            List<Map<String, dynamic>>
          >(
            nonCompliantFiles,
            (value) =>
                pulumi.Input.encodeList<NonCompliantFile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonComplianceReason: pulumi.decodeOptionalInput(
        map['nonComplianceReason'],
        pulumi.decodeString,
      ),
      nonCompliantFiles: pulumi.decodeOptionalInput(
        map['nonCompliantFiles'],
        (value) => pulumi.decodeObjectList(value, NonCompliantFile.fromMap),
      ),
    );
  }
}
