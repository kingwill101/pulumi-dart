// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'related_url_containeranalysis_v1beta1.dart';
import 'remediation_remediation_type_containeranalysis_v1beta1.dart';

/// Specifies details on how to handle (and presumably, fix) a vulnerability.
class const RemediationContaineranalysisV1beta1({
  /// Contains a comprehensive human-readable discussion of the remediation.
  final pulumi.Input<String?>? details,

  /// The type of remediation that can be applied.
  final pulumi.Input<RemediationRemediationTypeContaineranalysisV1beta1?>?
  remediationType,

  /// Contains the URL where to obtain the remediation.
  final pulumi.Input<RelatedUrlContaineranalysisV1beta1?>? remediationUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'remediationType':
          ?pulumi.Input.mapOptionalInputValue<
            RemediationRemediationTypeContaineranalysisV1beta1,
            String
          >(remediationType, (value) => value.wireValue),
      'remediationUri':
          ?pulumi.Input.mapOptionalInputValue<
            RelatedUrlContaineranalysisV1beta1,
            Map<String, dynamic>
          >(remediationUri, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      remediationType: pulumi.decodeEnumOptionalInput(
        map['remediationType'],
        RemediationRemediationTypeContaineranalysisV1beta1.fromValue,
      ),
      remediationUri: pulumi.decodeOptionalObjectInput(
        map['remediationUri'],
        RelatedUrlContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
