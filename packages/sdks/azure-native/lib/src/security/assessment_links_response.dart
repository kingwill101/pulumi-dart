import 'package:pulumi/pulumi.dart' as pulumi;

/// Links relevant to the assessment
class const AssessmentLinksResponse({
  /// Link to assessment in Azure Portal
  required final pulumi.Input<String> azurePortalUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'azurePortalUri': azurePortalUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azurePortalUri: pulumi.decodeInput(
        map['azurePortalUri'],
        pulumi.decodeString,
      ),
    );
  }
}
