// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'related_url_response_containeranalysis_v1beta1.dart';

/// Specifies details on how to handle (and presumably, fix) a vulnerability.
class const RemediationResponseContaineranalysisV1beta1({
  /// Contains a comprehensive human-readable discussion of the remediation.
  required final pulumi.Input<String> details,

  /// The type of remediation that can be applied.
  required final pulumi.Input<String> remediationType,

  /// Contains the URL where to obtain the remediation.
  required final pulumi.Input<RelatedUrlResponseContaineranalysisV1beta1>
  remediationUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': details,
      'remediationType': remediationType,
      'remediationUri':
          pulumi.Input.mapInputValue<
            RelatedUrlResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(remediationUri, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      remediationType: pulumi.decodeInput(
        map['remediationType'],
        pulumi.decodeString,
      ),
      remediationUri: pulumi.decodeObjectInput(
        map['remediationUri'],
        RelatedUrlResponseContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
