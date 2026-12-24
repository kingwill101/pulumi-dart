// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remediation_remediation_type_containeranalysis_v1alpha1.dart';
import 'uri.dart';

/// Specifies details on how to handle (and presumably, fix) a vulnerability.
class const RemediationContaineranalysisV1alpha1({
  /// Contains a comprehensive human-readable discussion of the remediation.
  final pulumi.Input<String?>? details,

  /// The type of remediation that can be applied.
  final pulumi.Input<RemediationRemediationTypeContaineranalysisV1alpha1?>?
  remediationType,

  /// Contains the URL where to obtain the remediation.
  final pulumi.Input<URI?>? remediationUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'remediationType':
          ?pulumi.Input.mapOptionalInputValue<
            RemediationRemediationTypeContaineranalysisV1alpha1,
            String
          >(remediationType, (value) => value.wireValue),
      'remediationUri':
          ?pulumi.Input.mapOptionalInputValue<URI, Map<String, dynamic>>(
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
        RemediationRemediationTypeContaineranalysisV1alpha1.fromValue,
      ),
      remediationUri: pulumi.decodeOptionalObjectInput(
        map['remediationUri'],
        URI.fromMap,
      ),
    );
  }
}
