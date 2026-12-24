// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'related_url.dart';
import 'remediation_remediation_type.dart';

/// Specifies details on how to handle (and presumably, fix) a vulnerability.
class const Remediation({
  /// Contains a comprehensive human-readable discussion of the remediation.
  final pulumi.Input<String?>? details,

  /// The type of remediation that can be applied.
  final pulumi.Input<RemediationRemediationType?>? remediationType,

  /// Contains the URL where to obtain the remediation.
  final pulumi.Input<RelatedUrl?>? remediationUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'remediationType':
          ?pulumi.Input.mapOptionalInputValue<
            RemediationRemediationType,
            String
          >(remediationType, (value) => value.wireValue),
      'remediationUri':
          ?pulumi.Input.mapOptionalInputValue<RelatedUrl, Map<String, dynamic>>(
            remediationUri,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      remediationType: pulumi.decodeEnumOptionalInput(
        map['remediationType'],
        RemediationRemediationType.fromValue,
      ),
      remediationUri: pulumi.decodeOptionalObjectInput(
        map['remediationUri'],
        RelatedUrl.fromMap,
      ),
    );
  }
}
